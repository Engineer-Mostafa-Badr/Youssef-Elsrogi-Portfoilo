import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

import '../core/app_state.dart';
import '../core/links.dart';
import '../core/theme.dart';
import 'common.dart';

const _cvPages = ['assets/images/cv/page-1.jpg', 'assets/images/cv/page-2.jpg'];

/// Saves the PDF to the visitor's device instead of navigating to it.
void downloadCv() {
  final a = web.HTMLAnchorElement()
    ..href = Uri.base.resolve(Links.cv).toString()
    ..download = 'Youssef-Elsrogi-CV.pdf';
  web.document.body!.append(a);
  a.click();
  a.remove();
}

/// Opens the CV inside the site. Pages are pre-rendered images so it looks the
/// same on every browser (mobile browsers don't embed PDFs reliably).
void showCvViewer(BuildContext context) {
  showDialog(context: context, barrierColor: Colors.black.withValues(alpha: 0.7), builder: (_) => const _CvDialog());
}

class _CvDialog extends StatelessWidget {
  const _CvDialog();

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final ar = context.isAr;
    final m = context.isMobile;
    return Dialog(
      backgroundColor: c.surface,
      insetPadding: EdgeInsets.symmetric(horizontal: m ? 10 : 40, vertical: m ? 16 : 28),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: c.accent.withValues(alpha: 0.3)),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Column(
          children: [
            Container(
              padding: EdgeInsetsDirectional.fromSTEB(m ? 16 : 22, 12, 8, 12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: c.border)),
              ),
              child: Row(
                children: [
                  Icon(Icons.description_outlined, color: c.accent, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      context.pick('Youssef Elsrogi — CV', 'السيرة الذاتية — يوسف السروجي'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.heading(ar).copyWith(fontSize: m ? 14.5 : 16.5, color: c.text),
                    ),
                  ),
                  const SizedBox(width: 8),
                  PrimaryButton(label: context.pick('Download', 'تنزيل'), icon: Icons.download_rounded, dense: true, onTap: downloadCv),
                  const SizedBox(width: 4),
                  IconButton(
                    tooltip: context.pick('Close', 'إغلاق'),
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close_rounded, color: c.muted),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ColoredBox(
                color: c.bg2,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(m ? 10 : 24),
                  child: Column(
                    children: [
                      for (final page in _cvPages)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.35), blurRadius: 24, offset: const Offset(0, 10))],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(page, fit: BoxFit.fitWidth, filterQuality: FilterQuality.medium),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25B5606A686
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5o+yIfX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=likuMq/2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=; b=s5o+yIfXGuYyGqUlMuUfMOhxQC
	VQMQOtIAo+33aUiykU/tN50HDE0g12hCsnwdacRoTYNLF0EOX7spovCc8EIMNS8XEIXdlgyZLhQ7i
	Y+B4QSoMpXznGGMvFJlOvkCK802HikCu9TQyddMlFhXUoUWZWR5Q2U4f3ho4klNOvG+UufDrZksu9
	XFTp3McRcpu1nhQW/Zmv8FHNlzgdEXfO6yInhpph7gEKhqi6gARay9Gr+Vw/Tol9uskYYhSWwpA3f
	uZZD/tV8YeuX6nvwhu/OQCGHdD4LLDHHBLUYKV6IIwKovGnOQnV4twgODtUYlsKxDDrTskECUvw9D
	CQ/fy6aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjb-00000001jfE-3xsf;
	Fri, 01 Jan 2027 17:48:11 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgiy-00000001jV2-3zbE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:08 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so63688045e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825648; x=1799430448; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=likuMq/2X/iv1vRrs8WpkiXtsvdKijCVSXLX/zHLYPcjPvaG8+M+jWR7+xEM3W/Sxe
         K2HuLpW153vIF76581k5Vho2lYEOoPmv546gb9E0Kt4Y34icLNgJFLgdu4WYIdwYS1Xd
         cAEmRwgB7eDEf3znnN4YxhVgyK6IbntUtWzyRCitmO11NB0DYWmjmii2sMFcW0f0Ks+6
         bz/7VYlTULtGERy9You6Kr//o8r3dcBr166Zd+LcSRJzj9WAmgFn4iJcq4dybvf/i59o
         Vfn2mBHfsypMTSa09sxu2gr8+PXIDon+3FIDL24MfoygyTWaTV+ZQJOtbS8uLt/JxKjY
         cLDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825648; x=1799430448;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=u5x11NB1laK+OYIUs7cMoUTKzLI9QmIKDqECfzNO5Bc7kJ/tl7PHSZNnyPqRJsbddz
         M2H3N84CxY8fFCDKDdlrsu+5u4bNLdmTnER4cfky9mCIB8XHxweXMNslZlskJk3jis2H
         J387fi6yDFZkDWFu1eU2P/LxER15Rnl9UhYDPeN4wQaqxwoVM6rngcBIjNVc3lyX+KyV
         GgzNCGRVCEX5lHPk1M/LyX5aJPaTVer2L6YrbyqepG2nKV+GYWxaxTy0qk89vTwxRq51
         h4klx8SkYY14poGeWW5LPLatro34sdDrDVncTnzpoA3kLpKCakFUSWf16Y8jhWMzG0UV
         dfEA==
X-Forwarded-Encrypted: i=1; AL+hErE/cd3Ni1TpFEX+WNwNoDkD9hEaTFY0MWBnvXm9MKKwo+i0ki35SIm+tmwybRWGlQCaNhk8Qtj+HfgIqb6KoThJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEYDRuXOi+3TfYZSsZTesCHnAjFOKBgOgax9rwt++KFRGFjyk72
	xiYTslEjegiWXvtaPuu3MUeIqsAxqpCwXNKc/rqsoKq2Vtna6g0aDKaT
X-Gm-Gg: AZFdTZcX/9ZSJIhIMa3/XUt1yYsWF1hgsHP1ZFPtu/KK3BYaqNr+3G26ons658T++Zv
	0H3fV4EmwAFcQXPS1MFPjObWKZ4udE4aP2fbKUnoDHRZgvoLGKY0CeSXxMt94f9JDc2SzjcLIl5
	ZGL0DIacTi1/HunO19h04pSmnGwuJ+LuZLDFCeye98Ma5Vf4SXzHj4/eGsVbdB0ug8ejzwnaLnq
	sr5b4Ob2POK/jdzIR+xM6dkMVpcZr0TBQUUVmDtEMC2Q/dXie2j+Yb0EHL42qMCW97Qcvgs0U7+
	IBff9boI4khC+QgUBxRA15Pq6XFlt31d6529iUuJaB+T/x9EE/apF/78njoOIJZcbPJtC8/Y1Jm
	/fuKOnjQfNKJz0+F8xmCy+r5IMDmjsnDeRFrVW6pDArs3z+1njR0akR4QrIuPrS1/KQxiLuBg2l
	6AgoKYnkVwG+4DqaAe/Bv+6gX5Ff+qjObqCdSUcButaBgBtjay0oYKpd5jETPM+YHSsyGOp+DMB
	g5FThGNtIaWYYcEyOoGNgxIAqIHuKVlwCFdjz6Yqhvbam1bXUBKUGKcp8NqiIL1LOXdB+StPC9i
	kOTVaARAbqD8Ff5/VRohbPY/LaEugxXsPIOR8xy/vtPm/Ha7nxS78znAtqj7A+EHVLVd/FmtHnv
	+3VoY6R1Do30/99VbUDrY
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr530177785e9.1.1798825647467;
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 00/10] media: meson: vdec: vp9: fix hidden frames, stalls and lost pictures
Date: Fri,  1 Jan 2027 18:46:49 +0100
Message-ID: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094733_023670_FDBB24A9 
X-CRM114-Status: GOOD (  18.08  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, christianshewitt@gmail.com, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series fixes VP9 decoding on an X96 Mini (Amlogic S905W, GXL). Streams
with hidden frames are decoded wrong, freeze the player, or stall the decoder.
Patches 1 and 3 are not only for VP9: patch 1 avoids a freeze of the whole
board, patch 3 a stall at the start of a video.

It applies on top of two patches that are already on the list:
- "vp9: fix NULL dereference of prev_frame"
  https://lore.kernel.org/linux-media/20261231162520.4873-1-sancelot88@gmail.com/
- Doruk Tan Ozturk's "fix use-after-free of in-use frames in
  codec_vp9_rm_noshow_frame()" v2. Patch 4 fixes the stall I reported with it.
  https://lore.kernel.org/linux-media/20260627063905.79363-1-doruk@0sec.ai/

Patch 10 works around the firmware, and also answers my mail of January 1st:
the lost pictures came right after show_existing_frame packets. I do not know
why the firmware misses the header that follows them.

Tests: I built the meson-vdec driver of f69035c81d74 with this series and the
two patches above for a 6.12.122 kernel, and ran it on the box. It was only
compiled, not run, on a mainline kernel. Decoded with ffmpeg and
*_v4l2m2m, every picture compared with the software decoder:

- VP9 720p, 600 pictures, 279 show_existing_frame: 14 runs of 14 bit-exact;
- VP9 1080p, VP9 with hidden frames, VP9 cut so that it starts without a key
  frame, H.264 1080p: bit-exact;
- H.264 then VP9: 12 times without a freeze. Without patch 1, the board froze
  both times that VP9 came right after H.264.

Without patch 10, the same fixes in my 6.12 driver, which has other local
patches, gave 5 wrong runs of 6 on the first clip.

Not tested: resolution changes inside a stream, 10-bit, other SoCs, and this
exact series in a player.

Known limits:
- a frame that was already output is not shown a second time: a clip made of
  repeated frames gives 200 pictures of 208;
- a show_existing_frame inside a larger packet still goes to the firmware;
- at the end of the stream, a pause of more than 50 ms while the decoder waits
  for a CAPTURE buffer is taken for the end.

The analysis, the patches and this text were made with an AI assistant
(Claude Code).

Stéphane

Stéphane ANCELOT (10):
  media: meson: vdec: do not clear the isolation of the HEVC core
  media: meson: vdec: vp9: do not deadlock when the buffers already fit
  media: meson: vdec: resume if the CAPTURE buffers already fit
  media: meson: vdec: vp9: give back every unused hidden frame
  media: meson: vdec: vp9: handle show_existing_frame
  media: meson: vdec: vp9: do not loop over the buffers in use
  media: meson: vdec: vp9: wait for a CAPTURE buffer
  media: meson: vdec: vp9: wait for a key frame
  media: meson: vdec: vp9: decode the last picture completely
  media: meson: vdec: vp9: show existing frames without the firmware

 drivers/staging/media/meson/vdec/codec_vp9.c  | 226 ++++++++++++++----
 drivers/staging/media/meson/vdec/esparser.c   |  40 +++-
 drivers/staging/media/meson/vdec/vdec.c       |  29 ++-
 drivers/staging/media/meson/vdec/vdec.h       |  10 +-
 drivers/staging/media/meson/vdec/vdec_1.c     |   7 +-
 .../staging/media/meson/vdec/vdec_helpers.c   |  41 +++-
 .../staging/media/meson/vdec/vdec_helpers.h   |  19 +-
 7 files changed, 307 insertions(+), 65 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
prerequisite-patch-id: 5a1177092667d9457e7941dba453af207a6d02e2
prerequisite-patch-id: f2293d2fe360dda8f22634971878b8f457579eea
-- 
2.43.0



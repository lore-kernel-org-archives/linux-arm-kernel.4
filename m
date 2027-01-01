Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7215606A690
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 00:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F31Sdyep;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdTsqeRP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=; b=F31Sdyepxl1gSFNg+W5ZHP+qmZ
	8/kBEgPM1k5inYg4ROepxizvGCII1FoeO8FFbx3ha7tNGMYawR6s+L3RSqN6CVQPLynPf7FRJZWHp
	BhPco9QOWk01Ey711p5br/Z5S2YJWhPjvEgyChx/7Yqsg79qZY+07p1wA8yV3snCb4Qj1OFiHvWK5
	GEGX+sUVf8et6lbwkLVNnZmazDR6kux0rFF/qDqKCT9Ts51QkWaJMhPfTdWTY5F9OIk26aZf0/A8C
	UEYKLr0vGTFFZqiHNK39G2riomeLH6PsYod6u/Q82ggVvIlXNBB6RDLd3ajhXPtuWoDRZrHDJeXaN
	L6kDMgtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKg-00000000j1h-1yB3;
	Fri, 01 Jan 2027 00:17:22 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQKd-00000000j0S-3BKt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 00:17:20 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so59296065e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 16:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762638; x=1799367438; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=XdTsqeRPS1MVjlNDnhbkBfaTnUN6SD8dGh+u4GC4O73vsDROM++hWO9SJv8Pa7K28t
         mUCZMT64Jy44Dac5HY8OaXbwsCGA0Vc9FP9zVnnSR2hSpvShfOQ5vuIzsqHikVwTu/Oi
         t9oT3f+VJbd/8nQDCGEIiWXS2v8FQ2jUdpgfrzb+51bbz2cRsT1SuD+mVwIarrr1Ul9V
         Yt3fbVtUw1lGQb8ANiId6SFHcAPSUm7Llmpmbg6xInL6skJt2oNbrtiSrBu9wnWIEf9e
         eWx8JR/JqbnP8f7fr0jGh/gSIKWpEdUeOcIsAVwTd4FP+h0nN13yEhTR8spYTbrK71Ie
         jBRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762638; x=1799367438;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=AyyTm7YtkrDxd+4gf+UlHn6FORh4aPHzJ8unSrlXnl0pVRErjHkT+jHdF7wD8BUfRz
         qD79p4/RZQxq3hrPpudxUG7xyxNTloDtxir+Xjc8pgmBoF6u7Fvg2qf+brXSM/XSQpF6
         CeDhT9irJe0GnX5KQOKxc271CBN9WvEl9AXu7949OyhKkkdR92n5CJFlJfxjp4Drt3kP
         6HHBTSQbrS2SEVSBayyBBV4J6HKvW5ZclBPVtu8uXLTIDahpWERaP+YE3fudONK3baCw
         bzC3C4b7eQfuJSJk7IopiemEnzAkof26Y7LMD1FZDk3jZSImDNdvHcfadW6e2zY/IEts
         ti0A==
X-Forwarded-Encrypted: i=1; AL+hErGYOTfo+DytBkNWwUHK0DsOE1lkhZquTiWwRRpcQpsAxxT6TI15N4fvMGKYpLKt4yofxol8/oMqOfcqKqR5Qrep@lists.infradead.org
X-Gm-Message-State: AB4q+uHVKAoS0bcAH1dZNkhbi6IC1ik3/Hdm9VwDv1Q0imqxveX7re3q
	yQhw4Y47kWcK11SctJhhbG4ZcV8gPtDdfMhK41Cr3TlF7vKLrR/DyCJE
X-Gm-Gg: AZFdTZfavS/iN5VIpV/V+EXrzcBHQEuZbSlRO6p1GJ2yIUSLzbI15Tf4+ME5tTnTRV/
	asgqTp87d67NKA+ijuQpW0X9yZV4abKm/t8V+zJxxlW5vSPvBTU/h027rPUWQ0lHmxqRZhSeuVd
	5V3HyD35JI4grs2OXarjwmR6NOP9uhJK9S+redFUBcPc77yvcaAC5Rd/DOy6WEjz2eMVYju0qox
	Qg+PBi/zkO3qBN8lNq+5k0jEjICO2St7NP0aU5x3OxeOivCUif20mSWQfHr8n2Xp/jxv5Qkgx9I
	jrmfq8GkeHw2oY7Vbhu1LaaBAitr/Bk8R3GAtGMNCDOYsE6khgLsPGElAwyb57tY4BggNzZS+y6
	390/x7jWGsmfI3hMu50eDKP4s0TiI528SlkPiWEjtmDM/wLBM7YYXJYYgTjtNhto2wwEahk7TUt
	WvZxnPWP4iEjmUaxpRpNW06DGb1L2AMaDU9nMJeX9uoliYsN/2snp6pWGj2wxx88LKizliZk4Kn
	K/9sLDAaQ4Dbw0ufPl9O5YlNvEzW4MKZ5Jy0awB0bAV9JJOpLpZl7RCUgqJcRibCuGN/mZvC9rv
	ZVzGoxcOvotZJIvt0tXSTxdo/K4n/UsezIy/k4SFJOR3xz/LatF+wfpJGQ==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr412347675e9.33.1798762637485;
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] media: HEVC: don't index the DPB with a missing
 reference
Date: Fri, 01 Jan 2027 03:17:09 +0300
Message-Id: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw5AQBAFryK91gkjPnEVsaCnh7ZAZhCJuLvGs
 t5L1QWBvXCAOrrA8yFBllkhjSOgsZsHRrHKYBJTpCZLcOSD0LPT/US79mgduYKrvKKuBNVWPeX
 8kk37c9j7iWl7O3DfD4tpJnd0AAAA
X-Change-ID: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=1814;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RygpTVDBrVi4g8YXCKisiDhdL7HS6cpKaLVqC72ped4=;
 b=8cCQnVJCVKq+mJz+XB+sKItL7ms04CFE6LNzq7E+BnmUln7gDxQgy5CpQ/bLdHgYqoim+8rnP
 Etov/X+EsgVB41UHqOZ34cQRnOkX4ewL3IM3AZ5/rEFrlaDtEKKhWnX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_161719_814415_0712BAD4 
X-CRM114-Status: GOOD (  10.32  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit afbe4bc252d9 ("media: v4l2-ctrls: validate HEVC active reference
counts") bounded the number of active HEVC references in the core but,
on purpose, left the ref_idx_l0[]/ref_idx_l1[] values alone, because
userspace may use 0xff for a missing reference. cedrus and rkvdec still
use those values directly as an index into the 16-entry dpb[] array of
the decode parameters, so such a value makes them read past the array.

These two patches guard the DPB lookups in the drivers and keep writing
the index itself to the hardware as before, the same way cedrus already
skips out-of-range H.264 reference list entries. Only cedrus and rkvdec
consume the HEVC slice parameters (visl only traces them).

The index part was first raised in Pengpeng Hou's "media: cedrus:
validate HEVC slice reference lists" (23 Mar 2026), which rejected the
values in try_ctrl; review moved it to common code and then limited it
to the counts because of the sentinel, so the DPB lookups themselves
were never guarded.

Based on current mainline (f69035c81d). No reproducer was run and I have
no Allwinner or Rockchip hardware. Build-tested with LLVM=1 W=1:
rkvdec on x86_64 (VIDEO_ROCKCHIP_VDEC=m), cedrus on arm64 defconfig
(VIDEO_SUNXI_CEDRUS=m).

---
Orkun Emin Sarı (2):
      media: cedrus: h265: don't index the DPB with a missing reference
      media: rkvdec: hevc: don't index the DPB with a missing reference

 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c   | 20 +++++++++---
 2 files changed, 38 insertions(+), 20 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>



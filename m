Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BB1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nq2DR8Nz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErS+fLEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=; b=nq2DR8Nzrid5ku
	cW8COVaFqj1CGry6GBfPqVCLh1lwP0nkJ7Hfywlc7sViIlvZajIi52O0vSdRPXp6p/kaDmZAv1zeZ
	V3vAUgGN2FA0di2u1L1klPG0xx3JUnCSiuVAR0ELt89DLab0dpBXl/glpcRGMYQyxEUJOEv/K2ooZ
	+7sKJW03dhevA/WaSXTVLSQvd4h1VPrrEkHzy352ACfUXzTscYljQ/PirWmSfYeCmlneCghUZXL1B
	ANtKiAyHA31sJ5R9rTLJLB0WFN6b0lync2vK7Tjpxo+s4kMSX4oMKN+YHcDgBMMet9VEho/zQaDAR
	y/PQp3TT/0JaAI8NEITA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDX-00000005TQl-29fB;
	Wed, 30 Dec 2026 10:47:39 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCd-00000005Sma-0819
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:51 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38a2a394335so9343301eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627602; x=1799232402; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
        b=ErS+fLEYspnf/jg3R6y7NnwThlvumBP1hdnWTOwRl9278N+KengloXzuNEVUgZYN2y
         FC/yioLgHyvA9uNGuK+DXX6lgYinW3dzOnNQNa1fOPVfUB1JaNYFC1NWy21E+bx/ZMgn
         tg3rje2Ae8DuIWwcyvDu5ekC3wYIzGzV3WpOD0S9tSH4x3lIpLh/cPgnKSszpWwmjFfm
         +yEzLDfeT0MHQyhegW37af5UvE47iVnVIqYpDpN16EZXW9PHYfi4CHJozh5P8r15s0Wf
         22pV02LRlC3ap5LG7uAMmaGSNsroh3yCukA3POtRKxMLkjC5mSbLPNEXNsXnY2Eci2et
         zpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627602; x=1799232402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
        b=IDszQhoMKvKyVJCdBP2O2WXg8oYVZM0MsJSs0VKfBwnoC0PTCngjeoQIhPmxnksmTU
         jN8JkOJpgG5j47Le5MQarcliZ3qOFphjPG8Sd817qRzy/Zm5I3rfTFPUOO7V7IdzqI9p
         6PDj9bkAb/lqvBvN7J3ZxjkwXaxPd3ETWN+zOetO9RHbz7zH222UOXzEYczizR5SDw/X
         daaaxE6PhPpKf16jNARA/j7yjxj8yEblpcMcVsL065OE2Rg9vb78MkNr63QoQ2QuRBMV
         i3ZizLddmZlO6dQCEQqjCi2vhdyhcJjSyVGMD9GgnUFum9nROcD+igrkZ+ChQw1xnKct
         tsfw==
X-Forwarded-Encrypted: i=1; AL+hErFSRBkstCoO1Na/r1b7/0v0ITGukRzrGR3iMz6WoybG7IfqV7lZxXdWgz14h1d9U3mrK+2NoEpS7E2b7SVnpRFs@lists.infradead.org
X-Gm-Message-State: AB4q+uGy5qC0swiwxhEr4lm0QtjOsW+Y0tZu/Q2ZQ//bDE7zbfSWqYNb
	gPy8HqcS8nuzwdzNeIoOeYmkCQiLM9Wb7qSCeXRMKIQj6UJnvyQEtaQB
X-Gm-Gg: AZFdTZdb8aJ6mEdo3WQd9a/z6vkX1sKrvVqU8MS9vwbee5gQtc8o7pL6wk90Vo5W8Iy
	MaZPVh+8G7aXYTH/rFTuEbXz7/FdKBBMgI+PgNRanfLyTSApa/VLxoZcalOIOWCBuZaKRZPM2ak
	brC+HgqxTT/jP/R4qiCwt3XOs95YLDxfz2ubAPovXynZcBt42ImrvEwQ41bjdL2NDt0BJM05ayO
	Kyy/qxwGEjY7k2cDZO6h6/NkLeNocXXTzUKp563E2pBaxWTRn1Vc3CGVDgUNd8Uei/kFz2eyCjo
	dSeiElr9j8e5jwsl1BzmysWA9i5lRXZ5h7GEqT59TtFcVrvlg4c8hOpn2KFUrDaPSY+r8BYPQP6
	c+TeKevT2z89mzEQ0M8GJIQDF3e80vwRjGHKv68dMxRop4vhImLbZ8fkapwqqg67cx7xTzlM0UT
	l32VEYYODk0k8qvxu6ng6gn+8/ljd97Dl/aY3PwZr3fRPl0ehicghIt2GCQY5Q5jeFTlIPp5XKs
	Qsv7OuaieQV9qY+/EQj4/NwrIBstkx1+mw/rJNtoNZbrv79v6KT5Ia5jzDzqt3jy7Vfgv94NDOB
	p2QIXzCo1kxRM04RPQDHofPjS954vwXyiaVWJU45ajsrfRXi0QZ3a5jHh0Zn/eGZ2qR0CLzm/vd
	+TrtsfjgBZVeIm4vy
X-Received: by 2002:a05:693c:65c4:b0:38d:3eaf:b7e5 with SMTP id 5a478bee46e88-38d3eafbd80mr14863937eec.18.1798627601734;
        Wed, 30 Dec 2026 02:46:41 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:41 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: rkvdec: vdpu383: Write the H.264 parameters where they are read
Date: Wed, 30 Dec 2026 16:16:30 +0530
Message-ID: <20261230104625.4f4c7c1c3bea-utsavbalar1231@gmail.com>
In-Reply-To: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
References: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024643_209987_E7FE6184 
X-CRM114-Status: GOOD (  17.75  )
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver writes the SPS and PPS values into an array, at the index of the
PPS id, but gives the hardware the address of the first entry and the size
of one. So a picture that uses a PPS with an id above 0 is decoded with
what the first entry holds: nothing, or the parameters of another picture.

On an RK3576, a clip with PPS id 0 is decoded right. With the id changed to
1, in the PPS and in all slices of the same clip, every picture is marked
as faulty. If another clip was decoded before, the decoder also reads
outside its buffers: that gave up to 11 million IOMMU page faults in 15 of
20 tries, until the watchdog of the driver ended the jobs. With this change
the clip is decoded right, and there was no page fault in 30 tries.

MPS_MW_A of the JVT-AVC_V1 suite uses several ids. It gives wrong pictures
that are not marked, and is decoded right with this change.

Rockchip's driver has one record. Do the same.

Fixes: fde24907570d ("media: rkvdec: Add H264 support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c    | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
index 5ec755733916..b2aa9a9bbaa9 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
@@ -79,7 +79,7 @@ struct rkvdec_sps_pps {
 struct rkvdec_h264_priv_tbl {
 	s8 cabac_table[4][464][2];
 	struct rkvdec_h264_scaling_list scaling_list;
-	struct rkvdec_sps_pps param_set[256];
+	struct rkvdec_sps_pps param_set;
 	struct rkvdec_rps rps;
 } __packed;
 
@@ -102,13 +102,8 @@ static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 	u32 pic_width, pic_height;
 	int i;
 
-	/*
-	 * HW read the SPS/PPS information from PPS packet index by PPS id.
-	 * offset from the base can be calculated by PPS_id * 32 (size per PPS
-	 * packet unit). so the driver copy SPS/PPS information to the exact PPS
-	 * packet unit for HW accessing.
-	 */
-	hw_ps = &priv_tbl->param_set[pps->pic_parameter_set_id];
+	/* The hardware reads the one record at the base address, for any PPS id. */
+	hw_ps = &priv_tbl->param_set;
 	memset(hw_ps, 0, sizeof(*hw_ps));
 
 	/* write sps */
-- 
2.98.0



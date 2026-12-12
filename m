Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F0F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 06:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sVIlhQBm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5xavBq/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DU6TL086cGmxFY8X/zRNJzJINI8Vvv0Qx9nQeJ84OVA=; b=sVIlhQBmWnJzLT
	bUAT3C1ZMiwVEVu6QJihrc5s3WK1IiTfogvw30yYO0qm36cNBBv01ejQzm+3Jv26RaaSAskVVRF24
	Ly60pINj16KB9WMx22Trb6QUa9TlyQy7MZyliy/qIJyxZ6aDcSJan48dW1VCdXFTFsxnEoKbHxHa7
	KMmuLbPT4j82jbm8QHr6r3tLHi7LnLmF2c7WRZX+Wcm1r/oP/cHum5jIzxFXAWY8Y5dp7Mg7CG4ll
	LF/FWUrvoTRRUGLN8wSIP0mCCirDa+wzaaSy7v9FQ7iwOvsmn6U6rlSKCCflLy6ayLzYg86y+JAvN
	yjEumvh1KkFS1my/ptpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGHT-00000002Zii-2keW;
	Sat, 12 Dec 2026 06:08:27 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGHR-00000002Zi7-1RHR
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 06:08:26 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38699cf08dfso2315559eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 22:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055704; x=1797660504; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DU6TL086cGmxFY8X/zRNJzJINI8Vvv0Qx9nQeJ84OVA=;
        b=H5xavBq/CNPtd66ZrpOvbjADcsFh4nSDqTplnPX9DzaThZccB7iiBCsFkK01RHF6ap
         9yi7n2O8BJKCnUhWphSYGjXh5Myc0ZHhIn+0bdEtVVoHpcG7lfG2QUFMVKv+OydO6N6p
         u2toDrU/ku1Oh1ueJgICPGgygeqsuPtoi3BPxs1TYhgOWjQiTW/HwvQHNlFBX3pFe1AZ
         BaasTml3jKFSrOTpLG4voMjvy34g9FWR3VjDpvy+DfhGxsCCcNBpWuWUz1UceeCc4UPN
         RvjlviG+L4nmcXMpgchP8hPdfy8xPDiLQrqhFTDD+WxioupgvmJKoDGOFgHLH9LWhgPZ
         XsgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055704; x=1797660504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DU6TL086cGmxFY8X/zRNJzJINI8Vvv0Qx9nQeJ84OVA=;
        b=y/kToN0gg8H2fz39moZUkSUbratOO40nmD4UeXpGMKK4gj7aFYNZ8qzdRN/RLeETFh
         /1qGeVWvvMAozIqUC6YNIZPqXLCj22PTmj/dgTsFIqMemMpv5uIxvJZ+3wyc2NIJE9kq
         0i9klpmjI5gcf8FJUDFQKOmufr/JDRMnYqBX6EH+NUxeGZq7ttZirtZQfpRw1hHsi5jQ
         pR44uLy6oh88W/QtGtIRVo27imogIfi/RbQcx+qhVZ149xSiqFc4kpttfldVAP9TFVFe
         n5W+vuOXLLKOG4MdFTUDcnzGyszXFc8tmUn4f2TZs2rjgg9itEbt+mG64r2m+98R/7lg
         WR/w==
X-Forwarded-Encrypted: i=1; AL+hErH8aQwGXlTKartOM3rI48NwBjZgOWxHRTk/iutP6A6ZFgowUkHX0bmDFWIoH6YYY9/YJDuCIhCaet+AUv1No5CA@lists.infradead.org
X-Gm-Message-State: AB4q+uEQhwZuYadSM/6YuS+H7ZSnn+anD+ztMp8Olr3qMqZkC2xBZ1VH
	dK1T7Z3v3HScEKIGjlArSczicE6vPShyxw+Yn4DFwiHy9AMTbdtWed8E
X-Gm-Gg: AZFdTZcPFBDkmgkT45U+WiZ/NpHKyu9zTMmcdDwA1J6f4fM/IJVipNQDEOZgrvEU/bg
	XW9KBKuemwxI0+j+Fc7ptGcmObvNm7yx6udumDZnJ6YME5TXEy44y4+CLk0kgvnxYO01/lEyn2h
	zPWY8cDZfOWs185qgW5jvIAqzKZ9lG/tr4GUc76HhpccVyfEDjPsOxxaRAiGWTNo9qJNcpTUPEW
	6eMvd07eIgxpsfKS5XXS4klssC8HCwa6PPtQsiP2MqY9/TNtrVufkPtbuNiX5mw0GLYnMc2xgwg
	my1bhzQk3+EfRS6Vwyo7zKNrVQD1sMr0pIo4YInY1P3ayErmKbmhdknK47bsyTLWyA1vpaiMdvj
	qdAVLtup6dARsuqWEVN/s0GbIL7GkMHJYbrXFU7+e9ecL2kl2WsQ9KM71lM147ghOvS0pkvaAB0
	3aZ1LOx1OapccjSxmfo0UJ9VXwmdtaLP4zrct6nlnwxB5FV9354gec1APRlL5tV1iq2fQ1XiPHm
	TPEUV1gg79oeg3fJ2jgpMGOkt52RHnFvxDxCoHqgLipIq3/vBek+irFlHnQBDVerl/a+RfXmi/A
	eUH7O2zGJNXG0VxqKuTDlQ1h5zETA0JbmzzzyRW1h5ASCoyCoUmtwQm4kXk0LZKdiiWzmG2jlEY
	ydGJD1eMXb2GiYpmn5R9r
X-Received: by 2002:a05:7301:6787:b0:389:b843:d67d with SMTP id 5a478bee46e88-389fc804e23mr38692eec.4.1797055704098;
        Fri, 11 Dec 2026 22:08:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm3057432c88.9.2026.12.11.22.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:08:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	=?utf-8?q?Sven_P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	kernel@collabora.com,
	Lukas Splavec <lukas.splavec@puresig.cz>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] media: rkvdec: Enable multi-core support
Date: Sat, 12 Dec 2026 06:08:15 +0000
Message-ID: <20261212060818.1750336-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_220825_406366_C50EB340 
X-CRM114-Status: GOOD (  10.90  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Detlev,

I ran the series on an RK3588 laptop (YourLand CodeBook, VDPU381, both
vdec nodes enabled in the DT), decoding H.264 and HEVC with FFmpeg's
v4l2request hwaccel (Jonas's PR #20847 plus three fixes of mine [1]),
and HEVC with GStreamer 1.28.9.

Base: it doesn't apply on media-committers next (fe39b5f05004): 1/6
fails in rkvdec_device_run(), which there calls
rkvdec_job_finish(rkvdec, ...) since 7b9b0b62d7ca ("media: rkvdec:
Handle interrupts without a current context"). That commit's
rkvdec_job_finish() takes the context from v4l2_m2m_get_curr_priv(),
which Sven's 07/17 documents as incompatible with parallel jobs, so the
rebase looks like more than a context fix (from reading the code, not
tested). The base-commit (8d7fe9885c62) and the 007722b8211f in the
changelog aren't in media-committers as far as I can see, so I tested
on plain v7.4-rc6, with 06/17 and 07/17 of Sven's RGA multi-core v2
(the two v4l2-mem2mem patches) underneath; his RGA patches don't apply
there from 04/17 on and weren't included. Built as modules:
v4l2-mem2mem and all its users.

- Both cores probe ("Registered core 0", "Registered core 1", both bound
  to the rkvdec master); userspace sees one video device.
- Conformance: the same counts and the same failing streams as on
  v7.4-rc6 without the series: JCT-VC-HEVC_V1 142/147 and JVT-AVC_V1
  130/135 with FFmpeg, HEVC 146/147 with GStreamer, one stream at a
  time. FFmpeg's HEVC run with four streams in parallel (fluster -j4)
  also gives 142, with 4607 interrupts on core 0 and 4579 on core 1
  (stock: 9186 on core 0, none on core 1). No timeouts, no kernel
  warnings.
- Throughput: N decodes at once of one of Jellyfin's HEVC 8-bit test
  clips ("4K HEVC 8bit 40M", "1080p HEVC 8bit 10M"; 60 fps, 1797 frames
  each), zero copy (-hwaccel_output_format drm_prime -f null). Total
  fps = N x 1797 frames / wall time, startup included:

                         N=1     2     3     4     6
  4K,    v7.4-rc6        200   199   202   204   206
  4K,    with series     196   360   361   362   361
  1080p, v7.4-rc6        770   775   777   781   780
  1080p, with series     765  1408  1429  1425  1421

  Every decode reached 1797 frames with no FFmpeg errors and no kernel
  messages (output not checksummed). A single stream runs on one core
  within 2% of the old speed, as the cover letter says; from two
  streams on it's about 1.8 times stock.

Not tested: RK3576 (VDPU383), RK3399, VP9.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, H.264 + HEVC

[1] https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/20847#issuecomment-106727

Thanks,
Weihong


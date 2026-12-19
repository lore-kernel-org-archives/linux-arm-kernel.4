Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6081606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 00:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=drJ8yMcu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9+KNNv3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=; b=drJ8yMcuRSx5LE
	tcHA0AUzNMO17haa0RtoNmA0F7TBiJZLn4UA/4YZrvPm2+1nLkOr08i68RxChTl00BA+/sCYHgiaV
	zckdbL5pt260ZJH3b8uMtmyXtHS7Fw+fk886zNB5lR/gn9MKmnIs4KCR++kOo4142e4OqbNzaEAsS
	X9tXAUwBKRXH6Mp7djnSTPB3ojx3RreOKvG5m9YpAz8LPaZEAF+DmlQp8zuPMZ/Ir4J2pXiuzEVt7
	AEoIPVTPFRahBFf+aZi1ELSM5y7Fabu/eGnUOEvFQe7VYRc3jtsiyztRQ/HG6pXuA4XY3scS7iZeo
	kzFonC5aNCr8l3u/SgEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiPd-00000003qTE-2zLe;
	Sat, 19 Dec 2026 00:35:01 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiPa-00000003qS8-3NCM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 00:35:00 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so735262f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 16:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640496; x=1798245296; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=;
        b=B9+KNNv3Z+Z3whtps/ic+5BnhjHZxBW5wKUT2XSDIBVIytQ0ptRLQt+wiPVEKEgOLv
         5HSIeMGj88hlubF1pNvo5gB4bUSBZc0Yi8sYT0L6OXkX8CxGt3lRo9m18jyWoSJ8zYLF
         2NB9ZBSXrU3wSLswsFHPy0uKqZYVdr/b5Om6Kb3x7BCSQhB+qxhmCWj3hJ5VJaiv2ayB
         OFV6kJvnOcwJ8HESwV00YcY/MjLyNRDqJaGh8rX8Wqj9CsqSFEF2qAmwZWKyj+phoxu7
         HamZstBzzMEOUawDcmaefkuu8k7QbWhtvkusi7rCd3M3cQGtzE8pYY0Jckqcv3GgGhLc
         uocA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640496; x=1798245296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=;
        b=W7vMRxGlLdUnAQ7edC/xcs0hyA9b/GNWDqmT0CF04/Erj+I+a5OlQIgZgrcks9xvLF
         KNP4RQfdqxmMngqQRAm9EBPnwLcY/QJaDoj4z5OGTxkf21d3JHRGXdz5fef4dGFh+GkZ
         L8oOiewuAtWm+LpxyKSCJdyPl4zgt3WkQoRyZG/nlxCHmVSBUwG0gyLnCNLSEwlfOVz5
         IhHfxcmzueIBRKJgpUBS8rTmuf5RT6M6m5c4LxnujCWfCp1ct5Im07v+vCovsZOULhJ9
         RygKM9WJEYUc2a1V9qlkRPnOCw4k3J8hMquBO4RwdnVmvDpKGGtFwaUTRWGvGd/ZnP6z
         JRYQ==
X-Forwarded-Encrypted: i=1; AL+hErH+k8Dq8hQceRaIZsKiczhr7QrWAwn7UNiDXNulXDFP5vP1Ui226VWRrrGLbW9gnZgBjJzSNIA0pklkI5gZFCaG@lists.infradead.org
X-Gm-Message-State: AB4q+uHLJ/0zoO/+ap90l4VwcKkE756Grw6JgMmgLJaanoz7OWKmZrnj
	7oObGP9PzzMYU9Q5gxhyTsSSIhnDXwGpCsdJFJV64Mh3wZEfgS+Cj9uP
X-Gm-Gg: AZFdTZfXbNsiGpf024u8Jk088Q4rYME8ot10Ui+9UrLbZ8VaFeQtwXlSVtcID+jIz2B
	xVKObmGYJv/M+7hBp4+OaJX4mVtoGlRFvdLciSzAhfDM+6PN8UjTtNxpXmwddc0immyBMa+b8RD
	Ryf3VBzAdurGu9L/T566vYUE+/ywzvmupDIqw6d2ugLSluBoK54IWe9blEyDSPCZIyOcsWJT8Es
	teb8NAAY2TFTigEO65Ki7R3Pha1zO02lWgyJscGMhBfp+dHxsin5c0SBwsE//5gWxKpzoQsH7xj
	FQYmya65etAIsha6UsV+6evWanLgzA7LyHX7qn4QJJaRiTAeIHg/d6DQ+YfH0gkCnheJAsNqdoP
	Ea4dxLXIcjBGkPybiFtEbz5jBktGflHCvzbwCl5yAbfRibYMSeX/NXjjFTffsNJFaqtYczi8lQf
	JdBflP6Q+Ft9xmMuVS5Bui8XrmeR25CLD6p6ebNpTUTSEItXhp+JjY+/TFZZHP0Q+rw8XAyXzu3
	de8gVdxeY6qOt5K3yixbIGvywvYus2V0wGvyArXFg3xNwg79qHJWGX9a1bZ292DB6S6o/Tn9Gu6
	EcxDC9c32DmvxxBWIZHrsaFzBOdastqDlFkZoA8/4hSKPHxm1uJ3CbeFcHCpSL68F2rK/1OJh2J
	4bLkFBhXLwFM0E0fLHOH94GUO4336Hn3MeKv6Rp712HzxkO61/JtwkTR9D/9Z8Lh7yNPCmrGNh9
	vrf88dH0qzWcTyNyiD6lBtdx1xTUsqGbstZDMbhNhtMeCoxQ==
X-Received: by 2002:a05:6000:220b:b0:4e9:a85b:f00e with SMTP id ffacd0b85a97d-4eee2b3b47bmr119039f8f.21.1797640496298;
        Fri, 18 Dec 2026 16:34:56 -0800 (PST)
Received: from localhost.localdomain (2a02-1810-ac22-8200-58c9-5e0d-cb04-ac57.ip6.access.telenet.be. [2a02:1810:ac22:8200:58c9:5e0d:cb04:ac57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedaad6e5asm342814f8f.0.2026.12.18.16.34.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:34:55 -0800 (PST)
From: Kevin Vranken <kevinvranken@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	David Heidelberg <david@ixit.cz>,
	Christian Hewitt <christianshewitt@gmail.com>,
	Marc Zyngier <maz@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Dang Huynh <dang.huynh@mainlining.org>,
	Piotr Oniszczuk <piotr.oniszczuk@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/5] media: rockchip: rkvdec: add support for the VDPU346 variant
Date: Sat, 19 Dec 2026 01:34:35 +0100
Message-ID: <20261219003435.42273-1-kevinvranken@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795279680.git.daniel@makrotopia.org>
References: <cover.1795279680.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_163458_899008_802055F1 
X-CRM114-Status: GOOD (  13.57  )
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

Hi Daniel,

On Sat, 21 Nov 2026 16:55:40 +0000, Daniel Golle wrote:
> Fluster on a NanoPi R5C (RK3568B2), GStreamer 1.28.7 v4l2sl decoders:
>
>   JCT-VC-HEVC_V1   142/147
>   JVT-AVC_V1       129/135
>   JVT-FR-EXT        65/69

I get the same scores on an RK3566. The board is a Miniloong Pocket 1
handheld. The kernel is 7.1.2 with v6 applied, plus "media: rkvdec:
Handle interrupts without a current context" v2 [1], and the vdec runs
at the rates from patch 5. The decoders were GStreamer 1.28.10
v4l2codecs, through fluster's V4L2SL pipelines, with the Hantro G1
decoder unbound.

  JCT-VC-HEVC_V1   142/147
  JVT-AVC_V1       129/135
  JVT-FR-EXT        65/69

The failing vectors are the ones you list, in all three suites, and
all the Main10 vectors pass. FREH10-1 and FREH10-2 also ran past the
timeout here; with a longer one they pass, in about 150 s each. The
kernel logged no decoder or IOMMU errors during these runs.

For comparison, v3 on the same unit gave 80/135 on JVT-AVC_V1 (through
FFmpeg). Luma was bit-exact, and chroma was off by a few levels from the
first inter frames onward. With v6 that is gone, which fits your read
cache explanation.

Two things from runs through FFmpeg (Kwiboo's v4l2-request-n8.1,
b57fbbe5), in case they are useful:

- On JVT-AVC_V1 FFmpeg matches GStreamer, 129/135, and the Hantro G1
  gives the same through FFmpeg. In JVT-FR-EXT, freh12_b and
  FRExt4_Panasonic_B fail on VDPU346 through FFmpeg. They pass through
  GStreamer, and on the G1 through FFmpeg. Both are interlaced, so this
  looks like FFmpeg's interlaced path on this decoder rather than the
  driver.

- HEVC through FFmpeg decodes wrongly, as your cover letter says. I
  tried Detlev's WIP sps_st_rps patch, which leaves out LT RPS. The
  decode errors went through the error path, and with [1] applied the
  kernel logged this 33 times:

  WARNING: drivers/iommu/iommu.c:2257 at iommu_detach_device+0x88/0xa0, CPU#0: irq/32-fdf80100/13914
  Call trace:
   iommu_detach_device+0x88/0xa0 (P)
   vdpu381_irq_handler+0xec/0x100
   rkvdec_irq_handler+0x30/0x40
   irq_thread_fn+0x24/0xa0
   irq_thread+0x17c/0x2a0
   kthread+0x104/0x110
   ret_from_fork+0x10/0x20

  Each was followed by "rk_iommu fdf80800.iommu: FORCE_RESET command
  timed out". The decoder recovered every time. On v3, without [1], a
  decode error hung the unit: there was no oops, and the console showed
  "Frame processing timed out!" every 136 ms until it stopped.

Tested-by: Kevin Vranken <kevinvranken@gmail.com> # RK3566 (Miniloong Pocket 1)

Thanks for picking the series up.

[1] https://lore.kernel.org/r/20261026124808.642373-1-a.kazinsky@ideco.ru


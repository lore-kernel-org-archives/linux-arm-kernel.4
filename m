Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7C5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C0otZX22;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4alKhc+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=; b=C0otZX22PPanl7rYqrybM8ZInD
	Q3bdOXFhRTzJ2A6/xJfHZd75dYZI3ozeb8BT7Qks0UHcKfWU5xP7EMZhsBAriXpW6YjHEJu0/05VT
	yjkozLE7xaKfaGzz8RyhGbs2AbfaraYVVM9fffoRwh0/1cjJJnKDPCclTu+L7cziGk9z7SqKCyrdR
	7xuOaVjtkXHTgyUgaCk18UErzIvkO+rKywFhZcFMOaLmtM+3So5w76ASSTu5vS4bpnxTtoDqy86uD
	5tFtq4jwkQ5+FUJL5z5fBLTcxJKmdW9M9frTM1gVtJeJ0hD20ihHFrlOqXwwDi2kBh5aBvLnrgcCz
	CDHsNp4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xida5-00000004WKl-1yPk;
	Tue, 29 Dec 2026 20:14:01 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xida1-00000004WJW-435c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:14:00 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b9c7878cc4so1194450a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575237; x=1799180037; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
        b=V4alKhc+79JoBHwmq7Ris9qE7oCGZH8HvWYOay6D0P6v7C4OpTg872kIAXGyvzKn61
         9y+ScW4Sdxe8MjgYcbadkuHmRLxEuvyg3dAE1fyhrCWsMx7L4Hbxc2skQPFtV4l08zil
         Rra3r2foF3XwPtwkEWSpmz6qhG2f91c5ULHnE4ZEqQzGEbihzu/TM0zDAYXsJXIZDri/
         HjDthph1r4QOf8T7u1n/t6a5pXbpS3GQbwuRjK8BQzJ7+3apjgUvwa+RJ9TYsehZromE
         Q7+EPZS3mmZz9uBz+6WhvuhshczeZ7n/hAceZwvG4pN5c6eplH9B2mHQdUV3M0LCbHe4
         0i2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575237; x=1799180037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IrKc3eZZvVk+K+AhBpF4B8cGhfzYs4gil8xTBow4SU=;
        b=Ms7UWwGTwSP/Ar/EQPCLIDBVBB9dKsCdnKWs1SHABfcWIFANCzD2ay2zldWAa1YHla
         RLi8sSCL28kIOOWyTPfYyQThOb0RsW2V53G9Rd+6amv3pWQFg8oAb4q5KxU1z6PsdS61
         m4/bxsQuvm5HgGw3bgmA+tBmZEfHpOgq08mtp/EpuEewdsNgvQqfuf5LXgYUz/PoMOmg
         OVEGbY5u/CMxnaKEkRyM4+AJo4armA+II91m6bMpnuLRQK1y2zCeuupHXFRmpUzmm3Zu
         PpIt1jZhyNUS35LFmMzwf5e4E1YBFshpw9S/4UdeoiObB7qrQsL+U4VTKgGZyAeKA1/P
         kiaA==
X-Forwarded-Encrypted: i=1; AL+hErFRZRiTVO3mp6gLTIBbgLK+6hl5jlMWBMyZE+BO51qDxssTuAWN9UscmXnSHmoEqHfa/365IyLyoKY+pYT1PL0Z@lists.infradead.org
X-Gm-Message-State: AB4q+uEIERVvh3mthoAqCcB6+H3sIxhiD+N+KlEsI2KSRuPLjVdX2/5K
	Xj3PvNnNrYSm5a58G2LXobY0MmqUSJ7aQPYMrmpNpEg6zLMprHIQKLRP
X-Gm-Gg: AZFdTZeCgtUCkpmqDUUMMq6NoSkjZdcgdV1PoIKXovi49MS4JzCcyquHLFiBbLRUWGD
	Iri+lnaafK7Z2AYeiZCWageIZfl47JPahYP09Lz2KcIz3aiAOV0ngxCavmElOnRDMSeBn83qNHW
	s+6/KYAKdt11GRce5ZYoZHKrxpYQh8zLwHeNcW0kgjxpFrX4WJREQ61KRs/wCgpvhoy7HyveJkQ
	VqR/PJZ/dT8ySa9PrGo+SuI2Ep2LPAmaP00rtF/5T3Pix+mc2x17YaAXu+qV4QaWz9hm97507Ts
	xJx6RqWNKM1DUOqwqOJ5sTiw81n1fbi1cAN7o7fnwQHBjAPT/wb+7/IIfUJ8FRaCD5zHqzLThZ3
	Vxw89wfE4shlnm0LEi4eJwGCqSI22dqsb48DOl00kfhaSUns05bHJxjgt3GhxTaDFiR5ppu8DXM
	zb3K5Pw40EPIaagC5kpfSnqiiJjjlav7DXfIIlpGX22os7dKrv1pZtYNnzj8UvNVCRbaNuNoF9v
	Xr7Rk6a/uN+fGL8fmAo7ilMF11fs7NAXC7WkySYb1tHzJUYYyDyaP8dhkerdrBRcD3COl6YvsbE
	dvD+SG1FU38GfuN/Xe6oTpzzVPyvnOJYKE2CWd4eMzK0EX9275/Q6NnUS8+bq1dflmDi2tmSp52
	hkJ8wKRA=
X-Received: by 2002:a17:90b:1c86:b0:3bb:98ef:916c with SMTP id 98e67ed59e1d1-3bbbae4f6a8mr31821211a91.0.1798575236607;
        Tue, 29 Dec 2026 12:13:56 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:13:56 -0800 (PST)
From: Faizel K B <faizel.kb@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Robert Mader <robert.mader@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	libcamera-devel@lists.libcamera.org,
	linux-kernel@vger.kernel.org,
	Faizel K B <faizel.kb@gmail.com>
Subject: [PATCH v3 0/2] media: rockchip: rkcif: Honour the requested bytesperline
Date: Tue, 29 Dec 2026 13:13:33 -0700
Message-ID: <20261229201335.583822-1-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_121358_005689_190B4E4B 
X-CRM114-Status: GOOD (  15.13  )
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

Hi all,

The rkcif driver replaces any bytesperline requested by userspace with
the minimum, and doesn't align it to the 8 bytes required by the DMA.
DMA-BUF importers that need a larger stride alignment, such as the
Panfrost GPU used by the libcamera GPU ISP, then can't import the
buffers directly.

- Patch 1 adds a 'max_bytesperline' argument to the v4l2 helper
  v4l2_fill_pixfmt_mp_aligned(). If it is not 0, a larger requested
  bytesperline is aligned and kept, up to that limit. Existing callers
  are updated to pass 0 and are unchanged.

- Patch 2 uses it in rkcif, with the limit of the line width register.

Tested on a Radxa ROCK 5B+ (RK3588) with an IMX415 sensor. With
SGBRG10 at 3864x2192, a requested bytesperline of 7936 is kept
instead of the minimum 7728. With libcamera, the GPU then imports
the buffers directly. That test also needed local changes that are
not part of this series.

Changes in v3:
- Patch 1/2 of v2 was merged as commit aeb54d6577bd
  ("media: rockchip: rkcif: Filter enumerated formats by media bus code")
  and is dropped.
- New patch 1/2: Extended the v4l2 helper to add new max_bytesperline
  parameter to v4l2_fill_pixfmt_mp_aligned(), as suggested by Michael.
- Patch 2/2: Use the modified helper and drop the logic from the driver.
  Only the plane 0 request is used now, the strides of the other planes
  are derived from it.
- Link to v2: https://lore.kernel.org/r/20261118203134.315591-1-faizel.kb@gmail.com

Faizel K B (2):
  media: v4l2-common: Add max_bytesperline to
    v4l2_fill_pixfmt_mp_aligned()
  media: rockchip: rkcif: Honour the requested bytesperline

 drivers/media/platform/rockchip/rga/rga.c     |   6 +-
 .../rockchip/rkcif/rkcif-capture-dvp.c        |   4 +
 .../rockchip/rkcif/rkcif-capture-mipi.c       |   3 +
 .../platform/rockchip/rkcif/rkcif-common.h    |   1 +
 .../platform/rockchip/rkcif/rkcif-stream.c    |   5 +-
 drivers/media/v4l2-core/v4l2-common.c         | 113 ++++++++++++++----
 include/media/v4l2-common.h                   |  14 ++-
 7 files changed, 120 insertions(+), 26 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.43.0



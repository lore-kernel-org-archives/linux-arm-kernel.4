Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BEA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zkG5o/H7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZuaNicEH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=; b=zkG5o/H7IAaVZ9dejBPxK4k/Ek
	rOjCUiBwTzAkT1BRghkT8m/3T/dJNkMQedYJru4Ya6CS1iF9E3itr33mXtc924MPbBu8RZBQNRTEj
	UgAHmRHs1RnknwJ8AoMRoFHYF/oH1L0CR1G2T8LxOXsf0omwUgZNcT/iSifiOt5RI1z/xxb2PbBeq
	YpU6DYMi7LBsB826C/Kgq3JYtIFmmWgNBnlT7666AJIKYyTIc+Qxq4y7C3XAiahZvIaCdOgOiIw3c
	JTs6KaO7eR7r4as29svdVSitAQkv4MF2DgQ2scMje68Q0kxF79bOeY2l4/66ER1nDTx+Cm6nfjTAw
	8KR0IcyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzq-00000005WKP-37Rn;
	Wed, 30 Dec 2026 11:37:34 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzU-00000005VzW-49gb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:14 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso50382875e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630631; x=1799235431; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
        b=ZuaNicEHebaHeMcBQaAsm1ypAaAHqHz+wab0TwRtxLHqzIjKYC3oDxGGaJVhUG613v
         DnMBMGdodF3LJ102oA6MMU9oDRv8R+bnQq4+4lYuyWk6eyfEG3hWr1V/3Rjw5eDh3yiI
         zi1Un+1ZEGRMLEacLkKIHcBJRkBE53VSW3dhm5uQMWDYgmjj89NzLu2jWqBfcQ3Rdkmq
         VK9VIoM36u1qyvSqKbJmQ5ywuqFFRZTDEq+MhtnOdgEEjax3ON1CuOHPTWgRgZa/NfQW
         7dz9CKYvMAAAlhrLVIR1DwnBiB+0i9gwAmBVhkczwnQSRPcYq6JX+KYAgUSQzntzqsjS
         m19Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630631; x=1799235431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/ylSIMXqUm8E+6ROviybo1A5Tt7WtETWsCmLsIYB4U=;
        b=JSpVNzfG6JHkuoc/Uoq/yPVwCS63q/Xs2O9Vh6n7hbjtehOdHWPg4iAnZ2wBiVClDd
         NvG0KyOJtocFzNNh59xQFM1BnXqpWxDLXmNKb03Ehm1gcsZ6VvHuc+tBRuC/bDDq1zHS
         yyafC7d2SrnSIvqbnu6GIZYlrMh0Xko+FJUm2+nU9ihoAn3SqcReLYQeVuZ1m1zb/7/A
         I7VJcAFQTU84hd9sKEOSgI/ko5f4XfdlLv86MjMB8eU74aLL8RP1oGSVE1CgN59fD8NN
         lJdVEfnHe5wFhNF1EGY2k5LulbbY4s1ruf9xX333526aBOzZpgpN9HxtZtx9qSku9KjK
         scAw==
X-Forwarded-Encrypted: i=1; AL+hErGanD+Di/VPfQzcFRNwp6wUdt4ezoI9vSRM9rEcMETIfSoJYHwA8J8+dZDykHBR2iliVJ4qI+u+XP9QUWevGW2T@lists.infradead.org
X-Gm-Message-State: AB4q+uHo93+ATSilD1903fcFw/wwvPAC26BW0vTGOnMkkf8M5plZXKq5
	yz/jQ/8Rg79t9OPQhQdimnZ5swiobpK8a6hR/vC0eITi7QmAXfd4qi6W
X-Gm-Gg: AZFdTZdPx+19KoWBKN3SoeeaAeQES1k40giZFfv1GfTHfeHJUIZivuaOnMpIDb6WUZP
	DGCSK/YhTfNPKsy+4uGy+V38hZcv9clwjNsOxn7wY9XwZ4+Hlcfg9YJNmEvW440t7gCVStwjC9e
	0t9WiEG2/JaWMgb+fVDV4TCgzU9z7MEb9gjXdeA1zG4YhKVri0YxOmNzXuhHkZ2ZnimlEhEIfld
	Xy42EQIcLPs4zO2s0WMEzP28b8YG52R0zjxm8u+rPuFqclwkT/pGm2uKTNm+zFPdX1WZ85OtsUK
	8SLlgyMASflEBnf9+68kJJyKV4T3lWETCP1FKBn+Y6XuC/m3pjWN5bTsH8VkYk1EDpqRexK3TaE
	dWI0Qblh2jVFcgK9z99iLATe9VUf4Z57v+4yXzSP0gr6WZQIbF66b0BqjVdw06MM63BBqE/WMRp
	m1Eue1gCD0Df+GQVAveE8mY3sk/Gq5Rv+mupzxGoW86bFLItUFu/VvTYsf8CA089tH2gIUcCDJG
	9xOPxUfYo3vUzE7E6xQ1zmom29NKsueev3cFT3eUfj8szm7jsaz5LIlYl2KCY+2m/t47uubR9P3
	XwOwPqWBbpTMw66Qa9DOc2BM3aeDQ5e88pAfDqR8eUUjKKcwTFL/GOsgR5bg619YCuEsjLGq65y
	OsfbRCchZUWoclY6LHurqOEktBkL2WHbf0Ag8Ji2/qEX96JJNLaY=
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr417416625e9.16.1798630631034;
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:10 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: rockchip: rkcif: Fix RGB888 geometry and byte order
Date: Wed, 30 Dec 2026 12:37:07 +0100
Message-ID: <20261230113709.1817123-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033713_049909_567690BB 
X-CRM114-Status: GOOD (  14.51  )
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

Hi Michael, Mehdi,

With a TC358743 HDMI bridge feeding the RK3566 VICAP at 1280x720p60,
the last nonzero column in an RGB888 test pattern was 426. In addition,
the driver advertised RGB24 for a stream that arrived in BGR byte order.

Patch 1 converts the width and horizontal crop offset to bytes on the
RK3568 capture path shared by the RK3566. Patch 2 fixes the CSI-2 format
mapping. Applications that already compensate for the byte order can
still request the old format. The driver warns once and leaves the bytes
unchanged.

This series applies to media-next independently of the packed YUV422
fix. Both touch the horizontal geometry in rkcif-capture-mipi.c.

I tested on a BigTreeTech CB2 (RK3566) with a Geekworm X630 and two
CSI-2 lanes. I built rkcif against the board's Linux 7.4 kernel with
local TC358743 and CSI-2 receiver fixes.

For capture tests I used a local version of the runtime suspend fix
proposed by Mehdi Djait [1]. It skips the CIF reset shared with the
VICAP IOMMU. Full-frame capture, cropping and three 100-frame runs at
60 fps completed. I repeated these tests successfully with just a
different workaround in rkcif_isr(): use pm_runtime_get_if_active()
to guard register access on the shared IRQ.

Without either change the board hung during the first full-frame
capture. Both changes are confined to rkcif-dev.c and are separate
from this series.

On the board kernel with its local line resynchronization code adjusted
to preserve the horizontal offset, the 640x720 crop at (160,0) matched
the corresponding part of the full frame byte for byte. I checked the
component order with colour bars on RGB888_1X24. For BGR888_1X24 I
checked enumeration only.

I also tested the horizontal geometry with the alignment checks
temporarily disabled. The crop origin needs four-pixel alignment,
while the packed line width needs eight-pixel alignment. Patch 1
describes the measurements for each constraint.

[1] https://lore.kernel.org/linux-media/20261112183208.2688580-1-mehdi.djait@linux.intel.com/

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

Benoit DE RANCOURT (2):
  media: rockchip: rkcif: Fix RGB888 capture width and crop on RK3568
  media: rockchip: rkcif: Fix RGB888 format mapping on CSI-2

 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 47 ++++++++++++++++++++--
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c       | 15 +++++++
 2 files changed, 58 insertions(+), 4 deletions(-)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1


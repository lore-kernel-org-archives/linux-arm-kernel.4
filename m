Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F1A606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RrKlJ9Ps;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLpCJtrJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=odhQ9LMVIfcy+XMIoxx7lHLsjYYPpvyvjNE1KV2YQZI=; b=RrKlJ9PsGR3GVZbLjcuovemEyS
	pLocVEToLFoEp/Fwt8LSMKpgMDNdjpQSOFdFb0epgnAmkalQnWPZ4snYow1ZC+DdSFa6v9CkACm0v
	H9/djjIcCMlRxiRYiv7j5RycgQa4sLQeBxyGqSB2tG+d7p2CnwYKssXIZZ8Fek/W38XXzJAUXUzsU
	PPjSeAypqWkSW73sTpFHu1vNrfV4QOIPdsKSLQgjJFEOv7hCUVGNvekmM19BJoA9eXNls+Of2lDQg
	OtJ1nUL1n8yxFtY4e1l+5FEADyPMxJQ4DStB2PTAt6c5y55bWHoBX1ggCk8gjKQTCVPs7kg68G7U2
	k/JMYzQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1M-00000007mLN-1yfI;
	Tue, 01 Dec 2026 12:31:44 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1G-00000007mHi-2Jgl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:31:42 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f020d0169eso57917895ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128297; x=1796733097; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=odhQ9LMVIfcy+XMIoxx7lHLsjYYPpvyvjNE1KV2YQZI=;
        b=MLpCJtrJyjqnSQzsa+uWPb1kWcZX+bcLJOk/+j6QgQAIg5O0M1rUy2S91pt7VdTLU8
         5jP0nXeVfnxDMm1zxbb0sn/OISMvUrXXw2097qR2wlUiiN5UwbnykiSHWDSdggJgB6nL
         JjgfSZAyB8C9VovjXjnvvUqDzfde2IUtmuI8EXpUyGx2cnv0oEoLEvsmsWv40WJGz9kg
         X2qbq3tMaJQn4uXZzmiEHc33lCJvVE/clZ5UtdOt6A4kv15Yldi7EdywzVhLto1kr6R7
         36y50/R13edxMc8+s9XeO5w0V5RXEJMs3JEDq34Cgw4BCfpbfEvt5jQ5OnvOS+zji01v
         3S9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128297; x=1796733097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odhQ9LMVIfcy+XMIoxx7lHLsjYYPpvyvjNE1KV2YQZI=;
        b=tupmwyQt2Ct9ufqfKUPxP7emSo0c4PBBBGyZgprYM7/iToGPgvfIx69jvMIIYwnFtw
         dbo1h7OjR5NhQluLX69xSdlEMX7jsthwh8U/Qg09QUYUfjPzs667znzXYxlb+xFuJ/UU
         F81uMtPgruuZgHXXnBADmpr3y4yPcX3o95fTbtlUefFnocGr7+pgXwF+Xz0Mt6lJL1FZ
         U34ZBf4naEh7kA1qOQ37GL+v8SNzS42DpexVWWO2IeDN9BTsmjvttUUX/P0h+mfNkHcW
         KNEV2+s9jGNHDhGDUZ8MPwaWKYMSO1vQhnjS4g+NvP5nAaZ/tSvg6ontVP6CqpF6TN1M
         GqXA==
X-Forwarded-Encrypted: i=1; AL+hErF26J3N5BTvTJvqkPrkXLceY+B1yZ/HtgCJSNZ+1as3wcTGsWP5vZAJzvIJVpvm5gsztY2/ssGrh/0HPHsr3qVT@lists.infradead.org
X-Gm-Message-State: APuU4Z8wyix2WxJU7Q4GfEISnr9yTerDnVZ+HYMTfJdIIW+LAFx3MNYe
	Nq3zv595XwOzIOcnA8xDZ0au2DyVq959A+ibO4w4XS0XDuhHMqlJzC6N
X-Gm-Gg: AZFdTZcn89UUOsoOzajgfPinmDLPpMVzIhdxJXtgXgccfDuDxVhTbPDshIgJDA3HfYD
	wvY6iPfUfdSQyuqIM0Z89pLPkwABJhqhPN+wwhNtygDe8DlSdi6nPnSoC0Gczp0XDBEvOATWvER
	IGLcfrh0XF3cr+hebhcogFH0WtUBFHUb8iUBP64flxrBhO+YrXb/ZsDhGyWUWrtyyHrU9azQHjS
	WWPmunhgcggcoPnZ7xRIABFBp1BnEogZdnlzvbYhljfRnhPsQn5vH8eFEinBQEiREBkJ2nxU5yU
	9ksOz+bikDVK24vECtfZH4lk3iPvRc7wQYz5F+sdcvCnVzhhjbjyGHh8cfAEPdSXSbtDYMVsPP8
	3BsLT1gIY7f85Gz40S0xaqnC28NgDok12E+bgylUZ3ONlHJ8WNTEdVOenMKoUm+GmrYlh0b1Wc5
	KF3MIrM8RVfuv00bxLvWojwyYWiSggQCfU71aosb9H5Mj1fw1LH3E2B3BW0vKv8ng/g2OP4WqDw
	QsV4hr0RSZFWK2p/kfEEnfIusa/L8WaHc+pZvR+ZbjmsWan4pAqF1m824Zu+EUgAmw6CYPi7njd
	KjvkRi79LF4mdsGVH5zpTH7yoPRulmLRBScNuEcqnpDLJX8AZU/tybtjI3y5YjAKJsd0CI9C
X-Received: by 2002:a17:903:19cb:b0:2ed:2c40:6273 with SMTP id d9443c01a7336-2f03f1c08c5mr383945065ad.40.1796128297057;
        Tue, 01 Dec 2026 04:31:37 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:36 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] mmc: meson-mx-sdhc: fix DMA error handling and add bounce buffer
Date: Tue,  1 Dec 2026 20:31:28 +0800
Message-ID: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043138_620494_10DCFE3B 
X-CRM114-Status: GOOD (  15.28  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf, Martin, and all,

First, please accept my apologies for the long delay in following up on
this thread -- some personal matters kept me from getting back to this
sooner.

This v2 series follows up on the RFC discussion [1] and addresses all
the issues raised there, including Ulf's request to see an updated patch
[2] and the critical bug flagged during RFC review [3]:

1. Fix DMA completion, error reporting, and retry handling (Patch 1/2)

   During RFC review, Sashiko flagged [3] that
   meson_mx_sdhc_irq_thread() only checked !data->error without checking
   !cmd->error before accounting bytes_xfered (and, in the RFC, copying
   from the bounce buffer). That same bug exists in the upstream driver
   since its introduction: a command error can report a full transfer
   length, and a data error can skip dma_unmap_sg().

   Patch 1/2 separates this into a standalone fix ahead of the bounce
   buffer change so it can be applied and backported independently. It
   clears bytes_xfered on each attempt, checks controller readiness
   before programming a command and propagates poll failures, unmaps DMA
   for every data request, accounts bytes_xfered only when both cmd and
   data succeed, and keeps DMA mapping errors local to the request.

2. Add 128 KiB multi-segment DMA bounce buffer (Patch 2/2)

   In response to Martin's question in [1], the comparison reported in
   [4] confirmed that MMC_CAP2_MERGE_CAPABLE alone does not help on
   Meson8b (Xunlei OneCloud): dma_get_merge_boundary() returns 0,
   host->can_dma_map_merge remains 0, and max_segments stays at 1
   (13.05 MiB/s vs 13.11 MiB/s baseline, compared to 69.43 MiB/s with
   the 128 KiB bounce buffer for 1 MiB sequential reads).

   Patch 2/2 updates the bounce buffer implementation since the RFC:
   - Selects direct DMA vs bounce buffering based on data->sg_len == 1.
   - Allocates the 128 KiB bounce buffer via devm_get_free_pages() and
     falls back to single-segment requests if allocation fails.
   - Keeps the tested 128 KiB transfer size and bounds
     mmc->max_blk_count so block-mode SDIO requests fit as well.

Disclosure and testing status:
- Codex assisted with refactoring the v2 patches and changelogs.
- The OneCloud throughput numbers were measured on the earlier RFC
  bounce-buffer prototype. This rebased v2 series against mmc/next
  (7aa13b7bc3a4) has not yet been compiled or tested on hardware.

[1] https://lore.kernel.org/linux-mmc/CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com/T/#t
[2] https://lore.kernel.org/r/CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com
[3] https://lore.kernel.org/r/sashiko-outbox-192112@kernel.org
[4] https://lore.kernel.org/r/CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com

ZHENPENG YUAN (2):
  mmc: meson-mx-sdhc: complete failed DMA requests with zero bytes
  mmc: meson-mx-sdhc: bounce multi-segment DMA requests

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 155 ++++++++++++++++++---------
 1 file changed, 107 insertions(+), 48 deletions(-)


base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
-- 
2.54.0.windows.1



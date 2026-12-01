Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38E7606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x5qqc0Z4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dw5UxxNu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=; b=x5qqc0Z4hvsDu7
	Mj1fGTG2OSS4smGNJuruMRgTkrxBRxwRnzQ7NEAU48NLEYjnF1XUS3V1dGw87I6Eb9XV2J4TDPp4n
	eWOLLLwtw7x0cR4DHuXTcB4FpTviEOy6mX0FTdEpfzWnb8X3O3RGj/82l8FP/0Fe2OMoVdVzaxRtC
	kVG70kq3Yp9WwJeR6I22+jmKlXTdWXTHfW506yCPb9r6OfXbBQj4/gruFoHg4viRX4cs+8KnYdO7W
	/WrKZ/3pQ5lHGvAlY5TYxtfOjcUqhaw4pwIatnQU4HErnWtzdwKr/zAR5+ktwUzjN7AkqJJJqKybq
	RDt87re7iTj9Oqfb1INA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1s-00000007miq-1Ola;
	Tue, 01 Dec 2026 12:32:16 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1c-00000007mYt-1hOd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:32:12 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f04b676219so63024085ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128319; x=1796733119; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
        b=Dw5UxxNuRFoi6CDb588UQQag3GKBPwqXFHe32HlEYMMvyRCxRieyN6bN7ZWbp9TOlr
         LFYu5NUjX/q6rFwRru3oadn+ffGIEoQcFYldyWFxrnons0g7I9OM2JHFu2RdN52Pni+W
         lPNY5lOb9q0m+jKLMs/1fSC9lNL6+jv4g2gVB0OsxY4o0SMhfytUakmii3lJwYH0h8mv
         mqdXY1V5oWPFDcdcf489kYGb3UlQpgRcV7EWKmG402ga35LVS3Kn3WYhpNkw/JCdNOUP
         pagQqm4ZOslTSKG8OKG5Oi8HNw272YboBk0Ip+c1yb7rbCIuAnpuQiZY0iyA+PcnBZqX
         Neiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128319; x=1796733119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
        b=i32RGre8mF0sAgnN71BGMhapke6RNMVo0KsKr3664KgfuJfCmPfgDwQQP3VgC79yx7
         8tauXlDR+p6YWz12gDGHGqE6RdCNawrgv96LMuUBwE+HWf6IpXR9CPGcQU4fBOb0MZYo
         NL/XbSwdynKS905wffVayuETUQsFVw5X+uQJz73Usfhh0NeWwh/wJfBjltjlM7Zov5NN
         OHoi9FteKtkXaejACGlKeCRflWeZQy1998YyvmYQpz+mxGH2e+91wTcM5UD52VsH1cxA
         wcEkTJscQ5LqXeIllT1/3zD6VxeHxHmLiQx8/GahC9QMrVzFAn6Rr4gjdLT8z9c2vmSh
         N9TA==
X-Forwarded-Encrypted: i=1; AL+hErFWLP0Se9/4KAibdjvR6+43ONJykpJ/03osIoy2R5CvPMHxXsE2FHPK7yI0b89FvJ7UwbWyqio8KBxhIqpradTQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/lZdtQaNHZedk59BFEq+ADeT81HbDMLjk7zdbLCCEf80spF6cZ
	g6QkY6kRPTQv1BnF8bHIcTTgz7uQrE/cVEY9+SCxd74MXz71+STV5hVM
X-Gm-Gg: AZFdTZf0ZWlbtwK4IqmuWX9trOJhftE0WpZ9X8jUfiL4mn66AQDb6Y7reMvkyRjvfSt
	Hu05l81IL2TEWWegYJHmjWRh9S+HWKYSLhbPyt4w+BulAxLlWn05xeJNniNVFHOMhPtCQ3Cg19N
	xFFsjOp3TTlLyvmKRfN5NbT7zRV2YuCOGwNgRktZw4yFlLDpP5dIf4aQQge0KCJCnLbzU69PWMz
	NWnx/XMa3FrnwVTabzBAjedDBb7lNDsk5i9C9dzXacxrKK7NzddzQM2VErAg4MgGRnSAcDFbD7D
	46wzLagLAQLsWeS7UWUHsAwkSPhvHVNmSQfXxV8Q1FnS0rK9DIy4TBgAFl2v9t0YjqxU1QMojI2
	IjfEDnWyoccQcH6eE4+qfpq+3adgXNAQyKhZC/97oiu+tj3vMvzgLiyNYgjqEYSeli98KiJTT0h
	J3td4xWs743abS+ExsFbRj78ckXu3zcT3pPB6PenmvJp3V9StqAoSFEyKafak8ni7T+ECZWlLh0
	/w++KDjYvREHk8bj5O3s1V8XV86uGEDCi5qDnXTkmOYplJGdjyOVhXcMIRR/o7dzHhr7VnMlown
	yqmtnwgf0CUrScALGgZ14xlzPxf48kokGdhs5aW0onxIe853ntVDWDOgs8FzqCmsQFXyDfpO
X-Received: by 2002:a17:902:e88d:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f03ef870f4mr391544985ad.5.1796128319469;
        Tue, 01 Dec 2026 04:31:59 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm184324165ad.63.2026.12.01.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:59 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mmc: meson-mx-sdhc: add DMA bounce buffer support
Date: Tue,  1 Dec 2026 20:31:50 +0800
Message-ID: <20261201123150.105-1-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com>
References: <20261031200925.3364-1-yuanzhenpeng210@gmail.com> <CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com> <CAEDN0nDjYLE5hy7gVLQ3hv1WESVJQWgc7T_8aLqzRui036A-_A@mail.gmail.com> <CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com> <CAFBinCCxfp65Fe0D1UnupghgiOkTB0-m=+L0kNSOUm7DzRFKcQ@mail.gmail.com> <CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043201_350728_C2C90BB3 
X-CRM114-Status: GOOD (  17.83  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 10, 2026 at 02:39:46PM +0100, Ulf Hansson wrote:
> On Sun, Nov 1, 2026 at 11:52 PM Martin Blumenstingl
> <martin.blumenstingl@googlemail.com> wrote:
> >
> > Let's wait for Ulf's feedback in the next few days if it's something
> > that should go into MMC core (either by default or opt-in) or if we
> > should keep it driver specific.
>
> I think I need to see an updated patch to see whether it makes sense
> to move this to the mmc core. And even it would, we can always apply
> it and make rework on top.

Hi Ulf and Martin,

First, please accept my apologies for taking so long to reply -- some
personal matters kept me away from following up sooner.

I have now prepared and posted an updated v2 series as a separate thread:
  [PATCH v2 0/2] mmc: meson-mx-sdhc: fix DMA error handling and add bounce buffer
  https://lore.kernel.org/r/<MESSAGE-ID-OF-V2-COVER-LETTER>

This v2 series addresses all the issues raised in this thread
(https://lore.kernel.org/linux-mmc/CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com/T/#t):
- Patch 1/2 splits out and fixes the DMA error completion bug flagged by
  Sashiko (checking !cmd->error as well as !data->error, always unmapping
  DMA, propagating ready-poll failures, and keeping mapping errors local).
- Patch 2/2 provides the cleaned-up 128 KiB multi-segment bounce buffer
  using data->sg_len == 1 for direct DMA, devm_get_free_pages() with
  single-segment fallback, and bounded max_blk_count for SDIO, along with
  the MMC_CAP2_MERGE_CAPABLE comparison details.

Best regards,
Zhenpeng


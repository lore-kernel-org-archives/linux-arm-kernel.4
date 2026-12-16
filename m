Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8196606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5G+2HRvz;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=diWJsqK/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=; b=5G+2HRvzhov4wExoCvTzNKKXCo
	I0PpeqVbt6ehZXgzdaUjmJv2uFiLYVOED4lQQbQ8P0SLYBQReSXYDZDd6gcD+riiGN8rPhFrs7+Ig
	ldMlbfYWPs9F8WmUvSAdoCuZC6aXYSqg/iZ3ytIIafO+GgS22qvgBYY+Q9VttkEoiQVhd5EEVXoql
	HV07csQmz3oSpsnE9Wgfxeg3c3IidC+4IhPubpV3bsnQZZ4BEdM7NASF/kGSzEQHLFrtiGMD6Y/g6
	ANcut8KJjUMef5nl6nLRGt75MOu3nA6XTub5v+u629G12NQLaB6mUbYk1MpRdPQDmQS2jZ7eqiutb
	voBh1wog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqPr-0000000E73o-34YE;
	Wed, 16 Dec 2026 14:55:41 +0000
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqPn-0000000E73R-41ZV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:55:37 +0000
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-560211b9935so20810191cf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:55:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432934; cv=none;
        d=google.com; s=arc-20260327;
        b=oYNsY2+xK/e5B54vUZnX7t0EZY29IdDTJhFdJbHkHvcWEk/3dI2sTen37zCOPRuOkf
         ojGVF23BEmo8DuI8yoa4K03yFrcXfyem05g/JayBRpsXEcN2wiHcAKIUDw7mbY5N/vkJ
         At9qvCdENTAgZ/IwsCc+3i5UzPjxKrF2B60z23Hj3swgcGRMsprjee5weA8+rS7fyi3w
         S/yWYKevus4OHGeJLDOCx6WKZmrcOAbMfUmDvLr1txJVW8aaC72CcMJ+4fYz8FhNGYSr
         jrExIjR1GKUj4big6GsFCLTeb49gC7P3ZdkDWjZOG/NusiHfGsi9x25RChLw9d48XW1l
         jPpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        fh=bm0vEr8TeoXVMa1f27rfDBOQNfWmVA6OK3jJATvTqWY=;
        b=qx+XrvCTok79HkL034g7HWQWWoVUQ+/5W6WKiAt+TqrRVRVTu+J6V0/90UqS8B5i2t
         tkEsqZHc9UIpZGjIyuxuVNmdkjGU8mSmyEUXaab5PzRPwWZEwkcTZOmAzaQi4awGj+eF
         yopdjOdYUEKyeEoAyRoskdzls4SXBeAVl6BqFkJPvDg6KkR1yQ58/Kjsm1LgnhdOv01t
         9TnI+Q2GSkbFv4PQhsZwsMXYg32zM/M8bacqT3QDU1C00YcBOpynrDZ6kinl6jZacTEN
         6OKiLIDy3GgPbgGijuiQsQrNlYoDo5RKuKpxpO5+GrbPJGOR1uXh6silWej2KgU3fxYV
         1MCA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1797432934; x=1798037734; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        b=diWJsqK/G1d1H/78/TKtO8PnFMipNykQFm2Y06aTPbcwUN5Ef5Gwgb5eObZV63TL4t
         sJdbLif8F1+gWUdFqn3ThTYaT6C04wPr2y8vZjY4Sm3PsW/etHMjyWBFH5AtuihUKu7L
         WgEWTN/OgcR0jqYh0ldOPHFcrWdES6k7SxdrDAtyNEAJ6d4owhD67+scpG3x4f4VSSVd
         8EVTcnn6wQseTNRQIyEAYBFsvzPJAPutRfxHEpy9OPC3t0EO/KROWC+6mEWuwkmG4zb5
         kDVtaNoHvu/T7VgSRiNtPmEtYBh0sYAcwE/E8Mr7lc7SpZtdFi16/Jo2Y02arpOW5Rxz
         1eyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432934; x=1798037734;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        b=zQLnfQuZBFuaIlPCfF15VBA8ikUJ3gJVe9DX7VzhvGr/ObSGRba7IsnD8kEaoapwzw
         S1/EP9gmfXNbOA6V7z+MwVxvd/QbYD2r1v9gQ+ucqteldPoprnlQ66/j6OvDLZqEm5mq
         BNK6Jt73T0S4rSjIejCucl5PEdGspOZZEE4BakgiJfHlU8fXrQ68lHtwXueRE1jHp87R
         q4lQPnAaWeN8o6uvRL1glRLFO2hThBLisV7gr6Wqht7l9Zw/NEWGKJJotgCGPP5nfp5G
         DmIfF2/g300Ux/CU2PDQG5SMHqq88Q3LkL5bvLRssVYGV3Iz+aSP5egM60y7KWus7wS4
         IarQ==
X-Forwarded-Encrypted: i=1; AL+hErFiL7cl2mrT6kLpI5u2KqnR5eS8w8s7SoX8H9Vm2CGz6bsaOtcTe9FO7JnKwTKKE1UYwXkBfTeFhD3UOopKABK+@lists.infradead.org
X-Gm-Message-State: AB4q+uHjR9qC/yaDfQNCblaRJHPdEqKHsUw5PU8sY5Rx1/6DQu1adzCh
	hE0ukOZ8y7iiNVX3kSB33/5DK7cpIwn0MPRlsukiHuSfuRvl893hqs/+K3Vlgof78i65xMYf/g5
	aIPrd6gGjQDA0TrLVtv1NADKdWRGzmMBcJ5YfLwcnfg==
X-Gm-Gg: AZFdTZetoMiiyyUlJJ5HnOAFsZfsAvDE3qTlhDkFGgjdj2tRCWsCKb/HbH9mtDXH1bi
	0Ed4n9YNFIR+PApBiU9HCm0AL5+/+iyMmiD2NvZJnYV2SeGwXa4LzAxV8IxiRy+7w6zwT39Y4NR
	GDSwU7em0Sa5V0W95OPmsdSEfvVVkwZ2qeeQaij8+UCRq6EO66JC7JTA5S03T+/42eyiItheaFU
	O+WUu5WrYE1DtTdKFWYNOtQZkYQSOFkCI067irH4I9vrMJmS6QIQnDvdwuleXd87Hk64eq8W+yt
	E826OC9MKGb4I0RipebXbC3HrOMJ6TEDKnlxfsF76NPNfmnW9MEFGH1oorMFK8CXHDp6kP8v5Jx
	8FjQxQ1JnP9ONRjBR4huOPmsveaoxcrVrtoSJqClVq2S0hyrsx/xQCFZOTeFwC/U9dEQwU20P9b
	7xsGEHw3ZmoC8AB9Si9wOFo3rvXGqUWFi5BEKaSUWaKmgZksgSZBLg
X-Received: by 2002:ac8:4a8c:0:b0:55d:3795:f941 with SMTP id
 d75a77b69052e-5603dc96357mr41513551cf.29.1797432933945; Wed, 16 Dec 2026
 06:55:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261106-acpi-mmc-v1-1-00934babd69e@thegoodpenguin.co.uk>
 <2ba59618-e537-4593-a840-744b2f26eb4b@intel.com> <CAA6zWZL1bSYNkOsRpANDwHSAK+Cp8GvbXnNHiP9fecA3ZP+Ctg@mail.gmail.com>
 <2ab4873f-cc98-418d-9358-df781e06c025@intel.com>
In-Reply-To: <2ab4873f-cc98-418d-9358-df781e06c025@intel.com>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Wed, 16 Dec 2026 14:55:23 +0000
X-Gm-Features: Aa3M54pq1i7jxVbk7lOENptHzstqEfXc-qeTR35cgMOp0fipo-dGFoYv4MedKCg
Message-ID: <CAA6zWZK0rTobMOu-EvBvTfzarDyd859x6pVCfJQ8zXDLKKSf-w@mail.gmail.com>
Subject: Re: [PATCH] mmc: sdhci: Use named initializers for acpi_device_id
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Hu Ziji <huziji@marvell.com>, 
	linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_065536_395206_5B0F4C95 
X-CRM114-Status: GOOD (  12.04  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Patches routinely prepare for later changes and say why.  The commit
> message must be able to stand alone.  Yours goes out of its way to avoid
> mentioning the actual motivation for the patch.
Yes that is by design. I can align the git message and skip the cover
letter altogether and make it self-contained if that is what you
prefer.

> Removing an inappropriate comma is ok, but for the rest, is it a
> documented style convention, or gratuitous code churn?
It is just a style convention. It seemed like a good idea to align the
style of these lists with the rest of the kernel's code while I was
touching that area. I ultimately don't care about it as it does not
bring me closer to achieving the goal of using named initializers, and
so I am happy to remove the list terminator in v2.


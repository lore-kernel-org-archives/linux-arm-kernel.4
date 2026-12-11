Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3288F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kBi0Dv8f;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nZM0Hx4n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Date:Message-ID:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C8BS3whcCiShLa6OcRRs2cFJiqo5an4RT44XaDoeRD4=; b=kBi0Dv8fiqrc1+eDdkkSvtmMnH
	wbVjDqHemSSXFsUMaPgZLL1vJ+REUAtkkiv/GYSdDB+5pH0x3NR2Z9CYL5XDZfPBD04Etyd6cyoYZ
	Mp5EKCY7qwCyI14tseUqFkS7HQXDcE88IBiN5qtKOI1VlOtm6MfFOrBiilvnHsl8UQQ0sfyXZ+CzJ
	eiCyUJoTSvX4EwltvCdeeeNTsaAsP5BxC831qge92uwpcCjnnz1aE4it6SRDyec7UTkY8PG4YRZg1
	yrZXeowoIe8gs2NSUXpDIZM91756KGuW+xRWYbydGeQJkXo0p7lENCHjqlqspbyGSuW838CO9QgXp
	cONcwnwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4L7-00000001RiL-19cT;
	Fri, 11 Dec 2026 17:23:25 +0000
Received: from mail-pj1-x1045.google.com ([2607:f8b0:4864:20::1045])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4L5-00000001RhE-1l82
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:23:24 +0000
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b45655b428so1310995a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009802; x=1797614602; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C8BS3whcCiShLa6OcRRs2cFJiqo5an4RT44XaDoeRD4=;
        b=nZM0Hx4nXFnq2+ORsynfohr6KkSLm40LSUYQqmhL8ZD3ybTrUDOwrLzhesOp3aWqja
         Sm39kmj4f0GCyMInii3xIkR3gQ1Ipg6M9G1KfVn4GcwO6+Md3FYu5KOQwPWx1bhSagnt
         ezFiXEEgQo6lMk0xOeMkxDCH4s9aIlH2Vd5Op4iIwmQA5GxckNrcbKilYTJ06qy0PDql
         WxxtgXvU9c1vIxPtGKFw4dWy1Z0Oul2eD4EIDJHM9V2iUQS8H3PovT4xX9796wOTytss
         LuQBCc76zjnUA75EMV7K3cb2PP9lycslG1gKEojaSgrQcF7q9aY+OudW8MWSb5XM4C7f
         krbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009802; x=1797614602;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8BS3whcCiShLa6OcRRs2cFJiqo5an4RT44XaDoeRD4=;
        b=lsphKLg3JJQ6iM0Be+KtJxRw5J/FtQrYzFk8MML4dndzh5W/b+gH6EbxNMrNaD/gmL
         i8+1fLpg6LtmTef3ORQV4FbrH40Ls17FBeufL8mcY3S5BMjKOIal5BqI7X4MfRlM+Fwa
         CUR0+5B+lF3COywDoqKpMup1mCyTONux/bHP9GwZcH6BXZwTv8ylU9ShosdpxP0kvbJD
         BV02mzful4uRh4jI01hAOV9Y/Ex83Z6Rcodga93sONu2eLhy9/owYQB7aOY38Q0QpkQl
         2fPcKYe4n4moiLkxsZZCgM1idZKjNyLxydPwXkq73excedNSvAxUm9+1voxW6F77CeUU
         glag==
X-Forwarded-Encrypted: i=1; AL+hErHRWzj1rsU7kQXHxnxTFAq3aOEDlns9XIwUgN2BrYFmbJBmnOrt8/LxD6TLtZ8R5N3wgh765fh7iF4oUk+KiDB5@lists.infradead.org
X-Gm-Message-State: AB4q+uFqD+WI6+7UYob5+7W3lvimahPl09Ag1M/UI+YCiseaNZjHQpSt
	d4elH95rM4wdQMynJs81A2HKQaWQPjkvYuRqIHr0u5IyCCRgiejhzwRY4tObVd7Wg9zz41IdQd+
	O3FtN3H+QF7Ddmho2UZx/Bw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: from pjtl5.prod.google.com ([2002:a17:90a:c585:b0:3b5:c5d2:eed5])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:28cd:b0:3b6:2023:69b7 with SMTP id 98e67ed59e1d1-3b8ba8253e4mr3057759a91.38.1797009801659;
 Fri, 11 Dec 2026 09:23:21 -0800 (PST)
In-Reply-To: <20261211162013.GA7232@e132581.arm.com>
References: <20261211155614.730489-1-ericchancf@google.com> <20261211162013.GA7232@e132581.arm.com>
Message-ID: <18f042e4c0b6b0d4.3137322e31362e3134372e313234.d8b9e.0000sendgmr@google.com>
Date: Fri, 11 Dec 2026 17:23:21 +0000
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
From: Eric Chan <ericchancf@google.com>
To: Leo Yan <leo.yan@arm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Sudeep Holla <sudeep.holla@kernel.org>, 
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092323_460558_DD58BE16 
X-CRM114-Status: UNSURE (   7.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Leo,

Thanks for the review. I'll split this into 3 patches in v3.

I checked the rest of drivers/hwtracing/coresight/. cpu-debug and tnoc
only use pclk (passing NULL for atclk to coresight_get_enable_clocks()),
and for AMBA devices pclk is skipped there because the AMBA bus already
manages apb_pclk. So setting .pm on their AMBA drivers would be a no-op
right now. The other AMBA drivers with atclk already set .pm.

Since atclk is only needed for components on the trace/ATB path,
cpu-debug shouldn't need it, while tnoc could if it ever adds atclk
support. Do you think it's worth wiring up .pm on cpu-debug and tnoc
in a separate cleanup patch now (even though it's a no-op today), or
better to leave them as-is until needed?

Thanks,
Eric


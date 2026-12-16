Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1032A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 04:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rbSGxakA;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rZ0MD91M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0Cv+adirvkZsdxEC6El5ZRyWAzLvIirAqNTVppY1DPU=; b=rbSGxakAnBGE6MtPvOk0h3aOAl
	Mo1edg1S1L11OrEe82ygxRFjchha+27IgXsbf+oG8GE2Ph4V40zPv3/SiwTL1ng/P4FGyEaO49qzW
	67UeBnIsyuxM+UrXpG7u/h7RGPMNkaF2JQWp1K7SA1jADL/J9Z8aLezb2aU0mZ9/pkA5I5qOWTgzF
	zZCLsaIvaoRBHzaFQVwbZT/4ibv1tv1DcbnvtqxaWaeuY55LwQoMV4ip4pPUROyNNb1Va5rT6/qlu
	Wh+wvYG2Q8wctmW5Z/Igd5HU+03okg0XAp7Ki/dZS7zp7d9ZNSR2Sja05EYsIaEcSBp6kFf35o5MA
	cCMv797Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgU8-0000000CN18-0IXv;
	Wed, 16 Dec 2026 04:19:24 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgU5-0000000CN0c-3R9B
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 04:19:22 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1171914b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 20:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797394760; x=1797999560; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0Cv+adirvkZsdxEC6El5ZRyWAzLvIirAqNTVppY1DPU=;
        b=rZ0MD91MeWcMQsei5Qm8p0rsqEAfZOpA6BMkujP4FuCCyRy8EmHEOJhT5kyI9GMBxH
         JX/sRrIfDdfayOdyhh5zEjhwb6wO4Va/yyWwrtwHHxT1/EsZmEZ5CZKT9bOzKubiyFgE
         ox1Xil5rX8ts59qGGIVI32H3elyXoKhuyfGbXe92apoEa4c58USn3a3mvs49czkqA9FM
         gg3ry10blq/LKtpQ9DJW3Nyc57dzbgNTaTCGF7xp+gR1Rk0EIA/z7Bupbej/fvRUojDJ
         IP9+NlcdSl9oXvMxd1r3PkK1A+UMEOJigcq2HstXmuXdKrMiBM8TEIHHljqnefLZJJXc
         rJ2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394760; x=1797999560;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Cv+adirvkZsdxEC6El5ZRyWAzLvIirAqNTVppY1DPU=;
        b=b/VNJvsClFEqfFpHA0eqs8vTHh4un2XbIKJoxlTzLT2qTm7CGBeP2MVVpHxgDNx+1r
         jY59BLfqqL4JN+X880AHwv/+/b7lP+j9DLzvA+3lev+ycr0IZV8aAIljWYTyK72y14An
         H9LTMCiPswguC5gnIoPHb38WM2ZO132FYOo6lqBFL51aQh4MzCtqCAXhZS8EzQYuAkSP
         PDguz5KUFhd1jELLUBrMYKvZxIvhGDpiYllwa/oViC98W5QmvXZY16o2C9gztoYgKTwc
         cM47Tc5clPUumkfaFB1XgoNtDT3yc4F8/GcpMNaAZX5Kt4i3SNPEUtXEMsqtM4ihnObt
         ftFQ==
X-Forwarded-Encrypted: i=1; AL+hErFHZp3NFqikxxPGLabuNYT/1PCjNPlulP3byZeAFWpOwm1ipy2bzn6GTn+9bS4JuhIFi3J24qYLX8j5nnVGi5s+@lists.infradead.org
X-Gm-Message-State: AB4q+uG/CKokwX/dEy0fRN6wsvWl9Y1O8al1Dasl0raKl6UwfBAEVHD5
	CslYsP0tTirWwC5Ame26y/T8AELfYhKs4wyu2SixBuK9hLPsqJkt8edJ4Q+qxtwnV3h1FaowIku
	xBQ0q
X-Gm-Gg: AZFdTZfhBzxneur0Gjpl1yVNhFoXi/V5jyaElnukSiGUqP1u/rU65JMEuqsyd5Z6mEp
	MH7jiKijknzDtZiEmdRNhiRoE9epLzEzsiikqrMsWsWu8iJWDa4yGOYTFFCpF2PY5e5eY3CeLtm
	SOvYZDu6MgjJi0Yw3riJaqiSGckzfE2MpnGGoDhh/aJhc9kZbYGGhaM8y22mjloazhBe6turzwe
	v/apTa22qLf/xF75VOjBOztKdDUPRANOVsXRu3Ds0BiI23GXQMGN5OrYAATNVD7FAi40jort5z2
	2jhBCwBneGBbn3+3jzjmENsLYrIc1yLR/B7kFOUZHMMpmitgxH449Nk8UDoi3bL4GBRn2Oe+Vc0
	bDn8pfhkC3iNEcVNEHcHU4rx4TFOagv51IgF5MtXs6j/msSmc1MyAbEOWRvs3+ccgrPD4JjSrW5
	wJLdbqUIx27lE0t92cdLE07v1rFYhyz16SU64QL5wjXr0g/iL4kB9tohjX7joFAW985/Ej5iPZP
	kji4BkbcJivi3sWlBCe3MsknjnyZB/MbGy0lSWHSiVhoSW/aiw9b4baD9PavZR4qCD6uO2I3sM+
	AOADY+UqngesA3gJoKk+gswPnD2iG87Z512J+KGtbLxbn/Z0Kow=
X-Received: by 2002:a17:90b:2711:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b94ca56a9fmr600698a91.53.1797394760283;
        Tue, 15 Dec 2026 20:19:20 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm7227771a91.15.2026.12.15.20.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:19:19 -0800 (PST)
Date: Wed, 16 Dec 2026 09:49:16 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm: mach-spear: remove pata_arasan_cf_data.h include
Message-ID: <ayIRRAb5IQC_erqX@vireshk-B250M-D3H>
References: <20261216040938.440040-1-dlemoal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216040938.440040-1-dlemoal@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_201921_867511_B194FF12 
X-CRM114-Status: GOOD (  15.97  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16-12-26, 13:09, Damien Le Moal wrote:
> arch/arm/mach-spear/spear1310.c includes the file
> linux/pata_arasan_cf_data.h but none of the definitions of that file are
> used. Remove this include as it is not necessary.
> 
> Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
> ---
>  arch/arm/mach-spear/spear1310.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/arch/arm/mach-spear/spear1310.c b/arch/arm/mach-spear/spear1310.c
> index 89d388388e02..e39782229356 100644
> --- a/arch/arm/mach-spear/spear1310.c
> +++ b/arch/arm/mach-spear/spear1310.c
> @@ -11,7 +11,6 @@
>  #define pr_fmt(fmt) "SPEAr1310: " fmt
>  
>  #include <linux/amba/pl022.h>
> -#include <linux/pata_arasan_cf_data.h>
>  #include <asm/mach/arch.h>
>  #include <asm/mach/map.h>
>  #include "generic.h"

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh


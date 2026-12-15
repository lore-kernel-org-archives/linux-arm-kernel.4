Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F84606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nPHIa+yr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMGjbOvH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B2glNYIQzK5+MCHlC7JSzEFmATmlMcZLHFb2vvKCFlM=; b=nPHIa+yrd5RCFDTh2/rcFhgNFs
	oy0iIM+l3HSovtQSz+vlNBh8xtv5llEWr9MYcD4PTsz2L3GRdqFR26hbIucSEztERKix0xIg3Po+a
	tZz6ybFVZCaETtqdFaFhg2jok6taor45V2E7vD7ymIeSlmL5mhfDNEerPym5KfSuk2zVDBKV/5ZM2
	Br4tBNJIkiWmoM3/1fVa+XYGZOpsqg3n47pmiRCVn+ISLNzVQ/iGmrzXW1RFnaBKygfQTjesjokpF
	E1dR6fDWUh/fqwXNP46aGpyR55fqKL0G9gcbHFAlDdth/OycYs0ADJS6zGZWRJuWHQ0mMz3Bm3FBx
	Y6lZ5NVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKvQ-00000009eCK-2Q9k;
	Tue, 15 Dec 2026 05:18:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKvO-00000009eC4-45LY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:18:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72F634393D;
	Tue, 15 Dec 2026 05:18:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0961F01564;
	Tue, 15 Dec 2026 05:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311886;
	bh=B2glNYIQzK5+MCHlC7JSzEFmATmlMcZLHFb2vvKCFlM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JMGjbOvHzznbDXc9zMUxVG+ZFvQpgO3tAAmJL4xCQcym0piwSKmP7tc/VvjJLXAJd
	 LTuAcBhAe1+QJI/ODAswth0r/BoyUjLF2bWUE/0Rw29DdznZYWhTP97x8mLyedAC/Y
	 BwYm/GmW6nRnuAiLgLoQOHnpN3A7YlzGJPxQW2EnIDmdxFwybryTKou8HFyX3KzCKm
	 /Vy20GJTqK0C3k/SJhW4hzQTj8J7pBR6UB/gy7sV0alUsKZFWaQkOu2CGeaoTRS2x2
	 ErTuEMtSR93L+kkBk5Kv7s8UGf9WRMjz81d2NjaXIN3J7DTAu3oMqjXojiwLwFkiLV
	 EIAJYl/P0AsIg==
Date: Tue, 15 Dec 2026 06:18:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: linux-watchdog@vger.kernel.org, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 4/4] MAINTAINERS: Add HiSilicon STB drivers entry
Message-ID: <20261215-outstanding-solemn-foxhound-ffd9e9@quoll>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
 <20261211223853.1543818-5-mmyangfl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211223853.1543818-5-mmyangfl@gmail.com>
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
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 06:38:47AM +0800, David Yang wrote:
> Add a MAINTAINERS entry for the HiSilicon STB platform drivers, covering
> the histb-wdt watchdog driver and the existing histb-rng hardware RNG
> driver.
> 
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  MAINTAINERS | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2f49dfb82fa2..65967c098ad2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12188,6 +12188,14 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/mfd/hisilicon,hi6421-spmi-pmic.yaml
>  F:	drivers/mfd/hi6421-spmi-pmic.c
>  
> +HISILICON STB DRIVERS
> +M:	David Yang <mmyangfl@gmail.com>
> +S:	Maintained
> +W:	https://github.com/histb-mainline

Please list the trees only if you actually apply patches and send them
to upstream maintainer.

> +F:	Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
> +F:	drivers/char/hw_random/histb-rng.c
> +F:	drivers/watchdog/histb_wdt.c
> +
>  HISILICON TRUE RANDOM NUMBER GENERATOR V2 SUPPORT
>  M:	Weili Qian <qianweili@huawei.com>
>  S:	Maintained
> -- 
> 2.53.0
> 


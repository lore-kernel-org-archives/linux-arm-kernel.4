Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E054606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DikhJUeI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aiXaryYX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fJ6jGHftAgA9xNmRAzy5I3UZR4C4uNKwuDyMU2Mmld8=; b=DikhJUeI2MtMlc
	aXclXwvaMf1T9rhzWfmPENSVjPB/dC6ECRO8McNV96Ni0L8OLG4nD+SgtyVwYcIwEurfg9iu96pE0
	uyCeemOF3gbb/7qE2xzmEg3MMiuQrduak/mTOdNQQ78D69mwrslgS/5Z59Q5QUe4h9zyYlvM91dfI
	aogBmckHWt7t2+ZltOoAi1pB2QWafkIQ10JycsZWM7jdtHeDWq3hZDdVA1xB7H2L8Lm9EZy1yld1W
	iFQjutYUgdr8gbWl+hWOX3Uur3wuA81EWtLsgEZ6FHmOX99PMlHu+UuWau6SYVJSSQynRAy9LF8+Q
	AT8ImptdrhoCIUaInHNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOk6-00000008NZS-0El4;
	Tue, 01 Dec 2026 14:22:02 +0000
Received: from sender6-pp-f112.zoho.com ([165.173.180.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOk3-00000008NYV-3s7G;
	Tue, 01 Dec 2026 14:22:01 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796134906; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=eULF8TfWCcwAAY00EZwyhDZnUOqb33kUpbZH9iiseylJb7KuXzF/SXwf9c7pblyW+AhEuAkmc8GX4MDVn3/XC2KXGMGYNG/r2wvORbJWoeIOAoT8lXlDa1twFl9fjua0UWGMMLVK/vkm9yjnlWhUEAz4l1gJT7PIoWbEw70vk5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796134906; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fJ6jGHftAgA9xNmRAzy5I3UZR4C4uNKwuDyMU2Mmld8=; 
	b=hTwznx5jrmmk31xlegS0JISX8sjVBMtibjfPzInu3spGB8Wl0NGOubkFPgirtNKVC1cKO/enVtBOYIidNwqFF51bnNlvWcvLadxFNI5q3er13+tR6rRjvuR1Q2hjHpAn1ZAlW8a5fGDCm48G9fCoiGnT2zjnVwVal6Rs9mFuP6I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=aiXaryYXedDgwexJneUayA/EqjVFdFgpMw3UR8vNtxJNONJSwTY+h8ogz2ew///FUXkguMlIYNtm1XurZDX2YmyyPIP2pbZ0ejmOlKUSMO8ih5T9YkMCobvXJC9Vr6HEcIH4Sajad/FPesKiTwynRhDvaQqBoDeH+tE4Z4RHEGk=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=fJ6jGHftAgA9xNmRAzy5I3UZR4C4uNKwuDyMU2Mmld8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796134903460646.647221506776;
	Tue, 1 Dec 2026 06:21:43 -0800 (PST)
Message-ID: <11bf1e03-1856-4fd6-8378-4423d2ad4337@collabora.com>
Date: Tue, 1 Dec 2026 15:21:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, vkoul@kernel.org
Cc: neil.armstrong@linaro.org, mani@kernel.org, heiko@sntech.de,
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261130131402.81012-1-hppiscas@163.com>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261130131402.81012-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_062200_022082_BE8C6E72 
X-CRM114-Status: GOOD (  16.01  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pengpeng,

Thanks for your patch.

On 11/30/26 14:14, Pengpeng Hou wrote:
> phy-rockchip-samsung-dcphy.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_ROCKCHIP_SAMSUNG_DCPHY does not
> select REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: b2a1a2ae7818 ("phy: rockchip: Add Samsung MIPI D-/C-PHY driver")

Please add
Cc: stable@vger.kernel.org
here and make sure that you send the patch to the stable address :-)

> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Michael Riesch <michael.riesch@collabora.com>

Best regards,
Michael

> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  drivers/phy/rockchip/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
> index 39759bb..0b9be5a 100644
> --- a/drivers/phy/rockchip/Kconfig
> +++ b/drivers/phy/rockchip/Kconfig
> @@ -88,6 +88,7 @@ config PHY_ROCKCHIP_SAMSUNG_DCPHY
>  	depends on (ARCH_ROCKCHIP || COMPILE_TEST)
>  	select GENERIC_PHY
>  	select GENERIC_PHY_MIPI_DPHY
> +	select REGMAP_MMIO
>  	help
>  	  Enable this to support the Rockchip MIPI DCPHY with
>  	  Samsung IP block.
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 
> 
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip



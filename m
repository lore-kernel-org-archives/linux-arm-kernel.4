Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034D5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 20:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VnWv7tWn;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IwXCF2Bu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=; b=VnWv7tWnrVD+0kLI950g3tDJ2+
	FNAm3aDlAEXyD3P7XfF8otf73B3hjeuCR7HecAuNYW/sjlpZQQ8zeGoc2Rm2buWxgsfksVG0dKPHZ
	hqYd5z7hJgm3NjrsZWYHvKq1wVS3YQrGYYllhVMTQI7Li9oRfZjgKWUiA8R9ol/C1cDsWgpe4eRMw
	T1+qzbcXWKf7HZltFGGmo/ehtY2du8sj/3HIrE7trGBrDqJliDMMBlFkChAHZ9JUE/dCuS4vYNnmJ
	FCOurwj48SLoB9HPjCkhBD6PkmyYJw5AX8eCf97ocp5xx3L96aCZ1UmmFjekIwXOQPd+t/C+AxCI6
	NGrMxGRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjbO-000000099jQ-3puo;
	Mon, 21 Dec 2026 20:03:22 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjbM-000000099j2-17dz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 20:03:22 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38ab585c86aso137904eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 12:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797883399; x=1798488199; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=;
        b=IwXCF2Bu88lgmazuPJV211vrMplyiWDTcUuqi9RWD0eFR1Sd24ogsjXvri7GnwwjAP
         OJLJJj2Q3hmUEGOMJSIZheF/IX1kRvGEFTmNKiBAHEJnrFGowciej6Iv/5vqtmnjAoFr
         2QVRz3CSXhm0YPZKNo8Dshtg6V+EFEOuFibT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883399; x=1798488199;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=;
        b=lgZt4O5OGyNRsMCu7Ep4dkFLfIcEvKDHeazTxZdUpbSrBBk1uOZdjQkGb5WKC1Hn5j
         jSRz1uk0cFbUh+B9tnA2zVjiAYhzdMLK0QJjtfIRNgFHLILvfdAPg8KCqumZ2q2h7AhG
         iXa0SXsU3rBF96HlVFmn+XuGb0/gvlUtPe89X+wrNOKRjLqjCqiWiXsQ8O1zLZ3AF27E
         bOTtNwYJOFIHk2eTmX+EQ/NQiuWyzcmqepKj2oDTf73n0SOR3qSNq/uNCorT0QyY/1oj
         ZTJwZ55mZgfB6m68ChBJA7pbzz72dn7epgp/iU3sg8ztwwx9qkoW0spFUtiVhQW9QPsN
         CssQ==
X-Forwarded-Encrypted: i=1; AL+hErGcGhPhUqejpmSHQiRxZZzW4vSNQcZxWjOllEixQeUgqJ4LGBCUkKQ/asm00PPsqlWAel7IT3M0Asl5oVcJTMJs@lists.infradead.org
X-Gm-Message-State: AB4q+uEEXaF7k+WSs0UGVOHmTXIWD+qCa5PzUtYkp/+o3mVJja45O22z
	vC4uws4R3wQ49ZGjNvWyp9MON1B6O5lPKMa3a3rC7EBVFVugK3DRxX/1PzuEkzD/Gg==
X-Gm-Gg: AZFdTZdnujf98zk/mWXOCM8tULFjaVYrfU3zxUuSMR+lk6IgUmMltedTufDEjRkx8me
	cQj3ssOHJelz+aliTOJ9qO7OW6xvRv7H1if2Qwx6A8Phl0MyimjT1iLFvz1iM1037ifyzUtud4w
	JgRSHytNR1kWYW+Vwo5lohmUdzyxhu6ldPDnWi772y42iHtcQ2TSlqn8eAVX1BGgvsltOKxqb+H
	ypnXomnOUhmPpMQHOgRQ/Qd05BGQ8UPGL1rSHG3tTHKrTtkefztjBRmOGs8H2QUk/iJ2UQ/Se8k
	idOP7epd0x//wh4vz5l5j9OD9z2qmzDskzXSlB02cEOPNcT9HeQOIZXRADeq3tRJ1LiCJSgPGtV
	lNwVeu3XcTIoT47jnaO3BGP/d83Gblz4WJcNgNdqzIVleFGaZAtMoc674b3p6qrffszvmpNI+tJ
	CafG5h2f4NrZg40h6fx34Ajde6WjHVEZXYKuw4amfxyA9D2KdNX8uakk2pCQsARGU/8ykUcCAgE
	D6sgCsTvBJqlDa93OK/Vipx9tQ8wvTyfnvTIpB72j+GGn8t5+jKpRH3BC+U/JP90zurQp+at5IZ
	OQd+zUkswn7u5nsjboqnhLDRt2hxTJJVNQZwwQdb2PHLvDCFOjW6nq5EjVYaYlx10LuoSwDokvw
	clGyjr30s1JP0rA==
X-Received: by 2002:a05:7301:2f8a:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a99fedb33mr11324403eec.4.1797883398717;
        Mon, 21 Dec 2026 12:03:18 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:9164:bb6f:9ecf:a6e8])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a338226sm26947280eec.14.2026.12.21.12.03.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 12:03:18 -0800 (PST)
Date: Mon, 21 Dec 2026 12:03:16 -0800
From: Brian Norris <briannorris@chromium.org>
To: Peter Griffin <peter.griffin@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Split Google Tensor SoC entry for Exynos
 and Google silicon
Message-ID: <aymGBFZIUk5iR_0H@google.com>
References: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_120320_343726_9750CD38 
X-CRM114-Status: GOOD (  26.87  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 11:53:47AM +0000, Peter Griffin wrote:
> The first four Google Tensor SoC generations (G1-G4, such as gs101) are
> derivatives of Samsung Exynos SoCs enabled via ARCH_EXYNOS, with device
> trees under arch/arm64/boot/dts/exynos/google/ and patches reviewed on
> linux-samsung-soc@vger.kernel.org.
> 
> Starting with Tensor G5 (Laguna / lga), Google Tensor SoCs are
> Google-designed under ARCH_GOOGLE with no Samsung Exynos commonality.
> Keeping both families under a single entry causes Laguna patches to be
> CC'd to linux-samsung-soc@vger.kernel.org unnecessarily.
> 
> Split the entry into two sections:
> - GOOGLE TENSOR (EXYNOS) SoC SUPPORT for gs101 and Exynos-based Tensor
>   SoCs, keeping linux-samsung-soc@vger.kernel.org, the Pixel 6 IRC
>   channel, and narrowing its keyword match to (?i:gs101).
> - GOOGLE TENSOR SoC SUPPORT for Google-designed Tensor SoCs (G5+ /
>   Laguna), routing patches to google-soc@lists.linux.dev instead of
>   linux-samsung-soc@vger.kernel.org and adding a google,lga keyword
>   match alongside [gG]oogle.?[tT]ensor.
> 
> While at it, add the previously unlisted arm/google.yaml binding to
> both entries, add nvmem/google,gs101-otp.yaml to the Exynos entry, and
> fix the C:/P: and F: entry ordering.
> 
> Signed-off-by: Peter Griffin <peter.griffin@linaro.org>
> ---
> Hi folks,
> 
> Now that we have a dedicated google-soc mailing list, split out the
> entries for Tensor SoCs into Exynos-based and Google-based. This is a
> follow up to André's patch [1].
> 
> @Krzysztof Can you take this patch via the Samsung SoC tree?

FYI, these conflicting MAINTAINERS updates are queued in the mailbox
tree.

e7608bb0de6f dt-bindings: mailbox: Add Google Laguna MailBox Array
d672166c3fc3 mailbox: goog-mba: Introduce the goog-mba mailbox driver

Not sure if you intend to resolve such things before they hit Linus.

> [1] https://lore.kernel.org/lkml/20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org/
> ---
>  MAINTAINERS | 30 ++++++++++++++++++++++--------
>  1 file changed, 22 insertions(+), 8 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 006c0f8075d1..edf82c16944c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11594,28 +11594,42 @@ S:	Maintained
>  F:	Documentation/networking/device_drivers/ethernet/google/gve.rst
>  F:	drivers/net/ethernet/google
>  
> -GOOGLE TENSOR SoC SUPPORT
> +GOOGLE TENSOR (EXYNOS) SoC SUPPORT
>  M:	Peter Griffin <peter.griffin@linaro.org>
>  R:	André Draszik <andre.draszik@linaro.org>
>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>  L:	linux-samsung-soc@vger.kernel.org

Do we want *only* linux-samsung-soc@ here? Personally, I figured
google-soc@ would be a useful target for all Tensor patches, both Exynos
and Google silicon. (I was only concerned about the converse --
polluting linux-samsung-soc@ with non-Samsung work.)

Not a blocking concern / do whatever y'all think best.

>  S:	Maintained
> -P:	Documentation/process/maintainer-soc-clean-dts.rst
>  C:	irc://irc.oftc.net/pixel6-kernel-dev
> +P:	Documentation/process/maintainer-soc-clean-dts.rst
> +F:	Documentation/devicetree/bindings/arm/google.yaml
>  F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
> -F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
> +F:	Documentation/devicetree/bindings/nvmem/google,gs101-otp.yaml
>  F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
> -F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
>  F:	arch/arm64/boot/dts/exynos/google/
> -F:	arch/arm64/boot/dts/google/
>  F:	drivers/clk/samsung/clk-gs101.c
> -F:	drivers/phy/phy-google-usb.c
> -F:	drivers/soc/samsung/gs101-pmu.c
>  F:	drivers/phy/samsung/phy-gs101-ufs.c
> -F:	drivers/usb/dwc3/dwc3-google.c
> +F:	drivers/soc/samsung/gs101-pmu.c
>  F:	include/dt-bindings/clock/google,gs101*
> +K:	(?i:gs101)
> +
> +GOOGLE TENSOR SoC SUPPORT
> +M:	Peter Griffin <peter.griffin@linaro.org>
> +R:	André Draszik <andre.draszik@linaro.org>
> +R:	Tudor Ambarus <tudor.ambarus@linaro.org>
> +L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
> +L:	google-soc@lists.linux.dev
> +S:	Maintained
> +P:	Documentation/process/maintainer-soc-clean-dts.rst
> +F:	Documentation/devicetree/bindings/arm/google.yaml
> +F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
> +F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
> +F:	arch/arm64/boot/dts/google/
> +F:	drivers/phy/phy-google-usb.c
> +F:	drivers/usb/dwc3/dwc3-google.c
>  K:	[gG]oogle.?[tT]ensor
> +K:	google,lga

Got a T: (tree) for this?

Brian

>  
>  GPD FAN DRIVER
>  M:	Cryolitia PukNgae <cryolitia@uniontech.com>
> 
> ---
> base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
> change-id: 20261221-tensor-maintainers-split-7f58f28b0d53
> 
> Best regards,
> --  
> Peter Griffin <peter.griffin@linaro.org>
> 


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50EE606A6A3
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M/BnLs8T;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ms0/yNf1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=; b=M/BnLs8Tj0QxD+
	ETVobklqW6TT8APKkcUNB175Oef7ZOxqTYx0OOoswrAaicGMfxE3CwdYiOcQ69vQT5TOCC7+lItln
	H41xzNtt5OjcyPrgHweEmWBr4A8ic4aEc5WQY7ClHGXjXLRDV78OfKqLxJUISLUgvBdPhRsvmPofQ
	kS/dZIFXWUCRvjgGzNaKuvspfwB3FPYyqe9N1PjnNbEu036OdBvHRMNQIAK6nnVOj9jQ+lVZJ+hcA
	YkfhVODSqeftFWGgn6dZHCy1avpLtwZOJUOO6P1qcVi7HZxOSqZYNCZQAk8Rqoe21UJyAOeQp1xrr
	GxAowwFlAqAGzDJDuVVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhoc-0000000BDKU-3WmS;
	Wed, 02 Dec 2026 10:43:58 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhoa-0000000BDJC-0SHR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:43:57 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so13097970a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:43:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208234; cv=none;
        d=google.com; s=arc-20260327;
        b=ffza+ABm+T9h/b7Yl0Jv34DfFIgeWbNES+AE73tA53mCyx53GApcrqImDDqSLcVnt4
         ZUwtv6W4CsdyIj057Pe0CXL3naTKGO4zQKkmxlzUr/VUBaVKsLmKmgc5yf2rZdRn0WRL
         34CZp7iwDf5+2gjVRb1W/QU8+b3+6uKGCis+Zc87AQRHNZbtzxy/8LKWIr5p/y6MAPgE
         VWEVQNYwJrYapUfHCA/qkxHc1ospXBxiiRUyh9DHFVD00W3FLDVRAy1vqf3j29N6MuZp
         jYweBjyVKF2+sBm1c/330fYP1eTE+TA3nVWronEErc+yP9e/75jkNyO6e/5r/byDv87G
         tEVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        fh=7TeJlTW4bDwkMWiLcHD4ps1e+3CnxeQ0PcVCwQmCXNQ=;
        b=Dnkx48xFDYnZ1wp7rcmSo4JZZlK5AT5f5o6ysC5KC1IIRGq7LnJy63v2AAivYFfWy4
         Fph6PMJP/O6KjRD32M005tTJplaZr4zcMtTQDcjXX5dpCq0fJArEgri1JEEpRX0F6JdT
         sogNtD/dghZY7+R/ZP4Mjl/AupIWHkFpRscWD+VVKKPIRypP6E9RvofE7nQ8674jw0xf
         AmYujO9wyG+SIg5oGY5BlWWsZQUo9cKTO0YWoHYmvVXYOuTzKlENNhjn8LfnUpEn9Mnw
         YweqXtdfE0tvaZwMiXcvvDPUVEN0A26Bd902qZpl+QGCogTTovUacidS1mic12v2boOg
         6z/w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796208234; x=1796813034; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        b=ms0/yNf1JO9hempdD3CtL5urjkg5UEz1c1AMTtOE9QhoJxXFEMCFZJNDBfFU3pVb9z
         Ql0Q5H32bASVsNINC4P7I+tXsi+xnHSDUY8OfX87OaGmpWtJ4nvwOqYmEzo88uV3C7T+
         sjuKn16OwpuG4kTabMdGH7AfwnlVjaXBl201c/m2DhHYfk5tFoX0y0C/8x6qmulxjcwX
         nNKzGZMN7c9adrUCFJOSnU0doTisokLptD1n3348Rho0EZ58OSQNXJE+QuB8Ua6F3/dx
         tMmZp831KaYO7yHzvBWgzgDqJNLtLNsE2tPXyASOl6cwILKVPZTYHYtKDWJbVFw9RS/L
         SCHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208234; x=1796813034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bLLuTnimCcZ+4iaZx2JhcONnQmOniI5oqdhClJf1nxU=;
        b=Nat2GQh+Lu5IRpbt914pvw6Y/p97pX/QuCyed1gm/eHEcUZZNUAPTpdDywAhPEHiBL
         DfwonVGhUL9iJDN3M2TjJFPMC3k0gktH2+4fjKsOMCFhDHxKhDfnvVZQjAn5rSYsoE9E
         9KTbFxp6ULMF28h0pOdY9jw21/NJsSmOpS9SKwkfARcgaOsFizCQhusvoAMc2oPs8Urs
         2pam+Lf8CvMPbSVRyHtJ4FhwKt2djzfpxvur3kewHIPjLdwoFkE9WscbxLx1/UI74v9L
         e/gwhW5uVbL0UwZ9nIb68GtZj1Po2MoFXP6jl14TM8hic1/IZFKpzWR+Dbj05U3NFGzy
         VKuQ==
X-Forwarded-Encrypted: i=1; AL+hErH3yBgBFJv8IGzakEhwbZApBEGUN8+bNfvFKwrn5DU4piAjJXmkKPRFRMPRrINMin+JhLHf8NzVkZlZZub3Rhzx@lists.infradead.org
X-Gm-Message-State: APuU4Z8L3K9f+blNDKuVTearWYVZw+eDKGDT5CF04hFS/aJGeRf7bnm+
	rOJ13yHG1lNJDzaOO3k5tGa05N/hzoj+UunqXIafS64/GRob0KfsVJG+HAT4kYQmWOKvp4VldgD
	yDFdG7V+cUj8eCWzqPTrvd7LpOBD9CJcOnlS+9c2uEg==
X-Gm-Gg: AZFdTZe3RsxnxeFYd5OVzT9euSU+RFh8ScXj8c5RToH3T2uKw7Qp0AffNHn89PWZvb3
	4I14XkVMgCApk7mKCMZZtlry+sVdzPVozH1JVTeETHTrwmby7EQCYNj1F1MqN3SmM42j0aCkrAG
	HFxACVqxsF2FLLopj/vxpmLSy3D+x+ggpdyckvgryT7lsqIZjJfhzLkBkMOSspCiC8v/i8xnjb5
	Ax0uY2csPAbUOb0Si7eFuiA7bh2wnLjaf7v3lwXyfhrjXpoRqiqN5M2F097wQgAkQyeablCnV1U
	4zMP43caZa7aG2T+pf0h0/Ux/vLsl0ztV4SHPuhYeQw0j5Y3NtUcdIOkNKeG8jMeyqfM9N8rWXo
	8CR80kNAql8/3XgcEY429GNxp+E1r86tCAFZ+T+R8tyh88vwg998/5Cnez8b05ro60PFntUw=
X-Received: by 2002:a05:6402:24a3:b0:6bb:3e3f:52ec with SMTP id
 4fb4d7f45d1cf-6bb3e3f5e7dmr15527341a12.22.1796208234083; Wed, 02 Dec 2026
 02:43:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
In-Reply-To: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 2 Dec 2026 10:43:40 +0000
X-Gm-Features: Aa3M54p5Qv6qOQ6oU74Qxaz0LjGu6d2D09uvGvTQO6hcunJTobsX1ahMILiwYMk
Message-ID: <CADrjBPoYPBB8CZS80xRXHQCfQWPyc1U7wjc9cTx6wqWML6FQeg@mail.gmail.com>
Subject: Re: [PATCH] phy: phy-google-usb: reset USB3 PHY before init
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
	Neill Kapron <nkapron@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_024356_194365_9554DC0E 
X-CRM114-Status: GOOD (  33.37  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 19 Nov 2026 at 10:47, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> google_usb3_phy_init() assumes that the PHY is in reset and that the
> Type-C Assist (TCA) block is in its power-on state. Neither is the
> case when the driver probes for the first time on Pixel 10, where the
> boot loader has used USB before: the PHY is out of reset and
> operational (lane0 phystatus is low right away, whereas it takes about
> 12ms for a PHY that really was in reset), and the TCA has been
> switched to USB already (TCA_TCPC reads 0x1).
>
> When the PHY is initialised in that state, the soft reset of the DWC3
> controller hangs in about one out of four boots on blazer (Pixel 10
> Pro, 12 of 50 boots), with DCTL.CSFTRST still set seconds later:
>
>     dwc3-google c400000.usb: DWC3 controller soft reset failed.
>     dwc3-google c400000.usb: error -ETIMEDOUT: failed to initialize core
>
> In addition, google_usb3_phy_power_on() waits for the TCA to report
> that the transition to 'no connection' has completed. The TCA starts
> that transition by itself after a power-on reset (TCA_TCPC resets to a
> request for it). Without a power-on reset there is no such transition,
> and the wait only succeeds as long as the event is still pending from
> earlier. Just asserting the PHY resets before initialising the PHY is
> therefore not enough: the event was gone in 8 of 32 boots then, and
> powering on the PHY failed with "PoR->NC transition timeout".
>
> So, before initialising the PHY:
> * assert its resets and drop the reference clock request, which is the
>   state google_usb3_phy_exit() leaves the PHY in
> * clear the TCA's events and request the transition to 'no
>   connection', so that google_usb3_phy_power_on() waits for a
>   transition that this initialisation has caused
>
> The resets are kept asserted for 1ms. That is the duration that has
> been tested, not a documented requirement.
>
> With this, USB came up in 20 of 20 boots on blazer, and in 25 of 25
> re-probes of the controller (unbind and bind of dwc3-google).
>
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB =
PHY driver")
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

> For now, I've not added stable@ as the phy driver only exists since
> 7.4-rc1. If this patch isn't applied before 7.4 comes out, it'll need
> the tag.
> ---
>  drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 2acdb2b0e534..4d70b2f1cfe3 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c
> @@ -8,6 +8,7 @@
>  #include <linux/bitfield.h>
>  #include <linux/cleanup.h>
>  #include <linux/clk.h>
> +#include <linux/delay.h>
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
>  #include <linux/kernel.h>
> @@ -366,6 +367,25 @@ static int google_usb3_phy_init(struct phy *_phy)
>                 return 0;
>         }
>
> +       /*
> +        * The PHY might be running already, e.g. because the boot loader=
 has
> +        * used USB. Start from the state google_usb3_phy_exit() leaves i=
t in.
> +        */
> +       ret =3D reset_control_bulk_assert(inst->num_rsts, inst->rsts);
> +       if (ret)
> +               return ret;
> +       set_pmgt_ref_clk_req_n(gphy, false);
> +       usleep_range(1000, 2000);
> +
> +       /*
> +        * Request the transition to 'no connection' the TCA does by itse=
lf
> +        * after a power-on reset, and clear the events of what happened
> +        * before: google_usb3_phy_power_on() waits for it to complete.
> +        */
> +       reg =3D readl(gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
> +       writel(reg, gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
> +       writel(TCA_TCPC_VALID, gphy->usb3_tca_base + TCA_TCPC_OFFSET);
> +
>         reg =3D readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_CFG1_OFFSET)=
;
>         reg &=3D ~TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL;
>         reg |=3D FIELD_PREP(TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL,
>
> ---
> base-commit: 749a4de370409464cf8501ec5b2451df45c84eb4
> change-id: 20261119-lga-usbphy-init-a624836eff26
>
> Best regards,
> --
> Andr=C3=A9 Draszik <andre.draszik@linaro.org>
>


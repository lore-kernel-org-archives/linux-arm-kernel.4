Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B97606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rSnWOkmB;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ysz11f63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=; b=rSnWOkmBt/Aw5q
	2cSIzZVeM+iXvOUCMcBsKIS+vcaQPmnIFlIKeXANZFF8vLj1yNxTA1JfhDKTJEykaajMXluFNe0VT
	DM2IJIEUVZokQRY7lG5P+W3PfWs9Shi+nbB3ILX7qW/Ru9sq80XoHrhTy5S+6ee5khvbT32timBgw
	FyB3pskeBepDJV18czU64IPQCpRFpiE+eu9qq+0Oy5Qw+N0LSA/+GWCJwgX+rgo6rKA8QzydpS3Js
	4vYm9sAXqEFMjf78ZjuNVgqfdLlskup6Vr9zmT9TxmPleIKpmQ/yxFegq2TU1QG8bcryerZudkQaj
	oDNN+M3k+cGO72YBA7qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPn0-00000008YL2-45OI;
	Tue, 01 Dec 2026 15:29:06 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPmv-00000008YHv-1Uxh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:29:02 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so18556623a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:29:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138939; cv=none;
        d=google.com; s=arc-20260327;
        b=eIJbi/vyDz/qlq5MOUprKfdLxDt4S2bhPFcELYOlv1YdTxhmhLU23+Ff6rNN0b1BRz
         Nc2QYsRbQheEk8Fr+iAnPL6DjpFy9vEF21Ot1gntpv3VfRm3pMajIIGyyzb02w06x1tW
         tsN9YPMbucAhi9rHDZ7eXAxf+b5OCOTO9+pcBpvhhKdcTem0y8L9T16eI48RZxMyAFmb
         fGsPsu7d7Q9yYnFRWi6rSSD6MKnXiMldA63AXa6f8FwyfNgA6KLj+B+JbjYmy0RAn/He
         yeX0PCldw66TRcgs2CFDQX6kO4JPihmPehfO5JICGk2sCG0lc0BTnQhamTqEhpLEWfeM
         rxLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        fh=7xRQJD2o3+Tf2fVOhfT1tHig4Kl+x0MD34HeZC6/J8g=;
        b=s/qeN6sxfGhWefsT0jwi89AbBCVU1p1FQB7mnMS2DPLRrvCazCiBihvw+lmJICh1bS
         Q+ASeqfNpEpRGsruknKhuWnYK2sP3NRgjf+p8mPhiKjOk0R3SHrJfnvtPgKpyfQY/MqC
         c1FKiey/x6/g13KSYC1dKgAUwlxWa3a43XzXDy+m0LtOcrGDMS0rtxwb74M4FyOfCaZ9
         3MsrBsyS/iWFwYAzZmFq2nxZvrS0dhr1iP3ra0GiY41sfomoD/cOiTFBjL/Dr41jL6B9
         RDxTrQtn7R6IRgOTogkLQ+hzVJBADNooQoEDt2iB8E7bJ+To9RAxXbLFKPglmBxMifbB
         TXCw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138939; x=1796743739; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        b=Ysz11f63iwdHBdfmOa0edj9mscB6C1JJ5OGznqfH4WacUtS+Aqh0NAnzG84d8wCFSw
         mDUhx9SZIzj2o1cmyYyyD2Jxmk3hsn9h2ZBiZ1rOzgP/XsaX7c2D7zTbqR8koW3p6cIz
         IVUkMUE93weG254H1568zbe2RY1HVr/9W37nZn/41YOtEj+u6QsChoHstvXiVwLFszaW
         Cgx85Ri92cBhV7PaMzYt6LB/pOeQWe4g7IFSvyyiHNRzgasL84QKX1TO7OvUmWrx2SFP
         YvpSIKi84kA2CPfsWX8Ruu/rQF6ROR1GCvnr2Lpy+bsJOinr7HWeatIZ3983VGz2womu
         Dgqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138939; x=1796743739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        b=1SAInll1myImTCwaAX9UMkmz5OUFuqelwd0v/HCRNs6KCYUT/emoCI8K7p6bxxbF3N
         tdU/qTgzRcc5aslraScc8MldkVkAJ+LxfFIJBNIP3e3TWNEM9eXu4A/HwKlK+VutljhM
         Ku3Jfyz0qOVazC65VAegGyAdLB9Dd4rzXzTg9wDGuwL0J7cQKDq36L1nGV4EMdZvkGHo
         045+oNIbd+fRxUMjpdJ1iHmJaJSu99awr0oSaWs6XBG+vg6MWEctcsTJeTcX5O83eYI+
         I0Aw5BVUA9/nEBkAvwT60SdTIOMfmOIcdUWvUskORmC08gH7gLyGbAgHQnn/acRBBVp/
         LCZQ==
X-Forwarded-Encrypted: i=1; AL+hErFGqGqLtUE/vEQIvd3bK7FmwD88mQbYJKyhFMshBW8ctnTZRNQN50wfJMmoRGYWdgsEEsx98Y0F9RflnnBH+x8K@lists.infradead.org
X-Gm-Message-State: APuU4Z8i4aZXAanbiEw2PodGm7n6p52DcuxgcpF38roJs3ZWjgQuP2T9
	dyu8Do2NY6XOgcWCN5DWWtYWRLDcFe7fUGNZVXSg8ge9e4Nwi+d4WYpOBQSJvrIHQtPjvsswfTO
	u/YMLHuctkD7Fqm8YR1nUdE5AZLPobB0ah81MaYW3Rg==
X-Gm-Gg: AZFdTZfYHcbPtutmyKNbI4F/crpn39HDdkBmsfI+r8qEEO2pWHedC3uF3ztKkVngemK
	4e0md0Y6CXv9bpYpRudMcbi8ET/MR7w3FTRLKXpBTwX7PtxQIyI+d3uyFTZ4h0ZR4s0/dbPQW9J
	TN94x2VSNzNP0GTcF+DjIVZLcnCmnq4MG94rCYIcCvXoC98IrVAbCxxslurAp4Pt05jFNO8atVT
	DJ1ViZsA1iDdmgENBPu8Ek3X0nB20dQgXaZWQzRMX65eamAosRx5khdZ+dFAJJzhK/8+2NH6XoC
	M7e1c9Mp3AEAVizvN8xihXyf5ewmdXaRsPDZsVyGopPNRUIjeeX+ONDLViCFvDmomomG9b7Gr5T
	d0ZtvaGKTwc56jvYMERAVoKrkt/RdbngjAHhcM+BRPjAQiyRpExhKSfzPLXLvOvbABmhRPUE=
X-Received: by 2002:a05:6402:444b:b0:6bc:3179:8ed4 with SMTP id
 4fb4d7f45d1cf-6bc31798f44mr2606133a12.17.1796138939314; Tue, 01 Dec 2026
 07:28:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-2-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-2-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:46 +0000
X-Gm-Features: Aa3M54rizXDwuT8dl1rCUHucBaVd9vZKTkNT5MfT1FnSFnOMQHCv2Gqld6M1yMc
Message-ID: <CADrjBPo93KmOY4w9h9qVW342S8oEHknE4dpmZvqKUP=F3vbVfQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] phy: samsung-ufs: embed cfgs arrays in drvdata
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_072901_532179_46639372 
X-CRM114-Status: GOOD (  24.37  )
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

On Fri, 27 Nov 2026 at 10:40, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> Each SoC keeps the pointers to its calibration tables in a separate
> array, and gs101 keeps the pointers to its hibern8 tables in a second
> one. struct samsung_ufs_phy_drvdata refers to these arrays using a
> plain pointer, which samsung_ufs_phy_probe() copies into struct
> samsung_ufs_phy.
>
> A plain pointer doesn't carry the number of elements, so neither the
> compiler nor CONFIG_UBSAN_BOUNDS can check the index used with it. In
> particular, nothing ensures that the gs101 hibern8 array has an element
> for both CFG_POST_HIBERN8_ENTER and CFG_PRE_HIBERN8_EXIT, as only its
> initialisers determine its size. In addition, the arrays are never
> modified, but are placed in .data, because the pointers they contain
> aren't const.
>
> Embed both arrays in struct samsung_ufs_phy_drvdata instead, with
> CFG_TAG_MAX and the new CFG_HIBERN8_MAX elements respectively. This
> makes the number of elements part of the type, moves the pointers into
> .rodata together with the rest of the const driver data, and removes
> one level of indirection. Drop the copies from struct samsung_ufs_phy,
> as the driver data is reachable from there.
>
> The hibern8 array now exists for all SoCs, so test the selected table
> instead of the array in samsung_ufs_phy_notify_state(). SoCs without
> hibern8 tables still return 0 without waiting for CDR lock. They now
> return -EINVAL for a state other than PHY_UFS_HIBERN8_ENTER and
> PHY_UFS_HIBERN8_EXIT, as gs101 does already, but enum phy_ufs_state
> has no other value.
>
> On arm64 (non-debug build), embedding the arrays shrinks
> phy-exynos-ufs.o by 48 bytes overall (.text -32, .data -176,
> .rodata +160).
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-exynos7-ufs.c        | 12 +++++-------
>  drivers/phy/samsung/phy-exynosautov9-ufs.c   | 10 ++++------
>  drivers/phy/samsung/phy-exynosautov920-ufs.c | 12 +++++-------
>  drivers/phy/samsung/phy-fsd-ufs.c            | 12 +++++-------
>  drivers/phy/samsung/phy-gs101-ufs.c          | 22 +++++++++-------------
>  drivers/phy/samsung/phy-samsung-ufs.c        | 15 ++++++---------
>  drivers/phy/samsung/phy-samsung-ufs.h        |  7 +++----
>  7 files changed, 37 insertions(+), 53 deletions(-)
>
> diff --git a/drivers/phy/samsung/phy-exynos7-ufs.c b/drivers/phy/samsung/=
phy-exynos7-ufs.c
> index 15eec1d9e0e0..ea3951ca1331 100644
> --- a/drivers/phy/samsung/phy-exynos7-ufs.c
> +++ b/drivers/phy/samsung/phy-exynos7-ufs.c
> @@ -62,18 +62,16 @@ static const struct samsung_ufs_phy_cfg exynos7_post_=
pwr_hs_cfg[] =3D {
>         END_UFS_PHY_CFG
>  };
>
> -static const struct samsung_ufs_phy_cfg *exynos7_ufs_phy_cfgs[CFG_TAG_MA=
X] =3D {
> -       [CFG_PRE_INIT]          =3D exynos7_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynos7_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D exynos7_post_pwr_hs_cfg,
> -};
> -
>  static const char * const exynos7_ufs_phy_clks[] =3D {
>         "tx0_symbol_clk", "rx0_symbol_clk", "rx1_symbol_clk", "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynos7_ufs_phy =3D {
> -       .cfgs =3D exynos7_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynos7_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynos7_pre_pwr_hs_cfg,
> +               [CFG_POST_PWR_HS]       =3D exynos7_post_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOS7_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOS7_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-exynosautov9-ufs.c b/drivers/phy/sam=
sung/phy-exynosautov9-ufs.c
> index 9c3e030f07ba..00b8eabd3cf2 100644
> --- a/drivers/phy/samsung/phy-exynosautov9-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov9-ufs.c
> @@ -52,17 +52,15 @@ static const struct samsung_ufs_phy_cfg exynosautov9_=
pre_pwr_hs_cfg[] =3D {
>         END_UFS_PHY_CFG,
>  };
>
> -static const struct samsung_ufs_phy_cfg *exynosautov9_ufs_phy_cfgs[CFG_T=
AG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D exynosautov9_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynosautov9_pre_pwr_hs_cfg,
> -};
> -
>  static const char * const exynosautov9_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynosautov9_ufs_phy =3D {
> -       .cfgs =3D exynosautov9_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynosautov9_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynosautov9_pre_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-exynosautov920-ufs.c b/drivers/phy/s=
amsung/phy-exynosautov920-ufs.c
> index 21ef79c42f95..7cf229b2b261 100644
> --- a/drivers/phy/samsung/phy-exynosautov920-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov920-ufs.c
> @@ -144,18 +144,16 @@ int exynosautov920_ufs_phy_wait_cdr_lock(struct phy=
 *phy, u8 lane)
>         return -ETIMEDOUT;
>  }
>
> -static const struct samsung_ufs_phy_cfg *exynosautov920_ufs_phy_cfgs[CFG=
_TAG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D exynosautov920_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynosautov920_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D exynosautov920_post_pwr_hs_cfg,
> -};
> -
>  static const char * const exynosautov920_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynosautov920_ufs_phy =3D {
> -       .cfgs =3D exynosautov920_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynosautov920_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynosautov920_pre_pwr_hs_cfg=
,
> +               [CFG_POST_PWR_HS]       =3D exynosautov920_post_pwr_hs_cf=
g,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-fsd-ufs.c b/drivers/phy/samsung/phy-=
fsd-ufs.c
> index f2361746db0e..d02742289654 100644
> --- a/drivers/phy/samsung/phy-fsd-ufs.c
> +++ b/drivers/phy/samsung/phy-fsd-ufs.c
> @@ -40,18 +40,16 @@ static const struct samsung_ufs_phy_cfg fsd_post_pwr_=
hs_cfg[] =3D {
>         END_UFS_PHY_CFG
>  };
>
> -static const struct samsung_ufs_phy_cfg *fsd_ufs_phy_cfgs[CFG_TAG_MAX] =
=3D {
> -       [CFG_PRE_INIT]          =3D fsd_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D fsd_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D fsd_post_pwr_hs_cfg,
> -};
> -
>  static const char * const fsd_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata fsd_ufs_phy =3D {
> -       .cfgs =3D fsd_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D fsd_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D fsd_pre_pwr_hs_cfg,
> +               [CFG_POST_PWR_HS]       =3D fsd_post_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D FSD_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D FSD_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index d4af94f3fed4..5b6dca37b5a3 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -131,17 +131,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101=
_pre_h8_exit[] =3D {
>         END_UFS_PHY_CFG,
>  };
>
> -static const struct samsung_ufs_phy_cfg *tensor_gs101_ufs_phy_cfgs[CFG_T=
AG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D tensor_gs101_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D tensor_gs101_pre_pwr_hs_config,
> -       [CFG_POST_PWR_HS]       =3D tensor_gs101_post_pwr_hs_config,
> -};
> -
> -static const struct samsung_ufs_phy_cfg *tensor_gs101_hibern8_cfgs[] =3D=
 {
> -       [CFG_POST_HIBERN8_ENTER]        =3D tensor_gs101_post_h8_enter,
> -       [CFG_PRE_HIBERN8_EXIT]          =3D tensor_gs101_pre_h8_exit,
> -};
> -
>  static const char * const tensor_gs101_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
> @@ -197,8 +186,15 @@ static int gs101_phy_wait_for_cdr_lock(struct phy *p=
hy, u8 lane)
>  }
>
>  const struct samsung_ufs_phy_drvdata tensor_gs101_ufs_phy =3D {
> -       .cfgs =3D tensor_gs101_ufs_phy_cfgs,
> -       .cfgs_hibern8 =3D tensor_gs101_hibern8_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D tensor_gs101_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D tensor_gs101_pre_pwr_hs_confi=
g,
> +               [CFG_POST_PWR_HS]       =3D tensor_gs101_post_pwr_hs_conf=
ig,
> +       },
> +       .cfgs_hibern8 =3D {
> +               [CFG_POST_HIBERN8_ENTER]        =3D tensor_gs101_post_h8_=
enter,
> +               [CFG_PRE_HIBERN8_EXIT]          =3D tensor_gs101_pre_h8_e=
xit,
> +       },
>         .isol =3D {
>                 .offset =3D TENSOR_GS101_PHY_CTRL,
>                 .mask =3D TENSOR_GS101_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/=
phy-samsung-ufs.c
> index 56c2fa53bf77..4f2db2ca83c0 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.c
> +++ b/drivers/phy/samsung/phy-samsung-ufs.c
> @@ -76,7 +76,6 @@ int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, =
u8 lane)
>  static int samsung_ufs_phy_calibrate(struct phy *phy)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> -       const struct samsung_ufs_phy_cfg * const *cfgs =3D ufs_phy->cfgs;
>         const struct samsung_ufs_phy_cfg *cfg;
>         int err =3D 0;
>         int i;
> @@ -87,7 +86,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
>                 return -EINVAL;
>         }
>
> -       cfg =3D cfgs[ufs_phy->ufs_phy_state];
> +       cfg =3D ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
>         if (!cfg)
>                 goto out;
>
> @@ -223,16 +222,16 @@ static int samsung_ufs_phy_notify_state(struct phy =
*phy,
>         const struct samsung_ufs_phy_cfg *cfg;
>         int i, err =3D -EINVAL;
>
> -       if (!ufs_phy->cfgs_hibern8)
> -               return 0;
> -
>         if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_ENTER)
> -               cfg =3D ufs_phy->cfgs_hibern8[CFG_POST_HIBERN8_ENTER];
> +               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_E=
NTER];
>         else if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_EXIT)
> -               cfg =3D ufs_phy->cfgs_hibern8[CFG_PRE_HIBERN8_EXIT];
> +               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_EX=
IT];
>         else
>                 goto err_out;
>
> +       if (!cfg)
> +               return 0;
> +
>         for_each_phy_cfg(cfg) {
>                 for_each_phy_lane(ufs_phy, i) {
>                         samsung_ufs_phy_config(ufs_phy, cfg, i);
> @@ -324,8 +323,6 @@ static int samsung_ufs_phy_probe(struct platform_devi=
ce *pdev)
>         drvdata =3D match->data;
>         phy->dev =3D dev;
>         phy->drvdata =3D drvdata;
> -       phy->cfgs =3D drvdata->cfgs;
> -       phy->cfgs_hibern8 =3D drvdata->cfgs_hibern8;
>         memcpy(&phy->isol, &drvdata->isol, sizeof(phy->isol));
>
>         if (!of_property_read_u32_index(dev->of_node, "samsung,pmu-syscon=
", 1,
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.h b/drivers/phy/samsung/=
phy-samsung-ufs.h
> index f2c2e744e5ba..f9680915545a 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.h
> +++ b/drivers/phy/samsung/phy-samsung-ufs.h
> @@ -95,6 +95,7 @@ enum {
>  enum {
>         CFG_POST_HIBERN8_ENTER,
>         CFG_PRE_HIBERN8_EXIT,
> +       CFG_HIBERN8_MAX,
>  };
>
>  struct samsung_ufs_phy_cfg {
> @@ -112,8 +113,8 @@ struct samsung_ufs_phy_pmu_isol {
>  };
>
>  struct samsung_ufs_phy_drvdata {
> -       const struct samsung_ufs_phy_cfg **cfgs;
> -       const struct samsung_ufs_phy_cfg **cfgs_hibern8;
> +       const struct samsung_ufs_phy_cfg *cfgs[CFG_TAG_MAX];
> +       const struct samsung_ufs_phy_cfg *cfgs_hibern8[CFG_HIBERN8_MAX];
>         struct samsung_ufs_phy_pmu_isol isol;
>         const char * const *clk_list;
>         int num_clks;
> @@ -129,8 +130,6 @@ struct samsung_ufs_phy {
>         struct regmap *reg_pmu;
>         struct clk_bulk_data *clks;
>         const struct samsung_ufs_phy_drvdata *drvdata;
> -       const struct samsung_ufs_phy_cfg * const *cfgs;
> -       const struct samsung_ufs_phy_cfg * const *cfgs_hibern8;
>         struct samsung_ufs_phy_pmu_isol isol;
>         u8 lane_cnt;
>         int ufs_phy_state;
>
> --
> 2.56.1.839.g22a8290db9-goog
>


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D34D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gkgtgm7t;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pMv/b32u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=; b=gkgtgm7tu5wDxP
	2HCcQPHGH5raIs0lK/S18cME+va7D5WNcyzh7K4sUOxpbhRS7bsqtoy5DyJyuFeZxMvtEnRmlWmYc
	g0niSsgpDeHzrT/KHki7zCbN/7e1OgM4saHqjJKWtzsTg6rU+rJnidLHP0BOVEtoGmapAztkKiu5O
	Usw1cMEi8AJhqOBEwdMZJMvQsYQ0CCkURpMAmXRLFomRSVqFr+MxBpqILY1nBwLFNmmgiYYdg1wn7
	jqaXBZNyIIh7n7cWhKDTy+60IOvDAXB5VQGm/QzMMzoYjSV3CDWFGPcjzaU4BRfE3g26KJF15Ez6A
	OWg9BNwD9O+9we688baA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPmG-00000008Y4N-2t0Z;
	Tue, 01 Dec 2026 15:28:20 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPmD-00000008Y1o-3nXM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:28:19 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so7946650a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138893; cv=none;
        d=google.com; s=arc-20260327;
        b=XBsZCDbswYVPIqCRRMV4l2HLEPc/MgsnrHcDGMA+PpKRlO/59UYD0XAU8o1N0Rnjqq
         M9pM3kojKTxJxypntjM4yV5Lix1UZEXRXW0Gh+HJyJsvSIyrQLPDzEYqxP+1pi82BGO+
         PYVeyDMPh9uO1JAAqq77NCsdA/JtJo9+j14lsfHP5asWSFtHpMpLADDN+bfgwbc8Kcgh
         r1izRVjqD1WDqU1k2R57kg8VWYxX98cX/6Nm3VpiWHRp1XJI3YpdfIcvzy0tQKzi4lgy
         cGdDdL7N1a9+AJPDAxJHFXsO/zUAFNbZ8FVLQB9+aw/yRkWuxc/ti95b2PHQegfyhHvY
         v8GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        fh=n4AOC5ceqd+o0NUAcwIKGzGAyZpFXUom0CkQ4GQ7XAc=;
        b=dLZ8WW5JgehUZLWtxUqpNyZGHYjUI3LznEeqXwM4CM/tRL/E76YDmWfEFBFFUPQ4GI
         6/DAy77I+/mMB6TY5sJicIUNtU+/Noih367kmp5ODIUhaED64qA6kwzHp5iaCnHPA4Ya
         HNe0eJ6C3q+rKAAqXFi3Mtd9uzCJtQsGCMydxMXb6aml6ERzRWwgThVEG8fRGg0KeONk
         jymqA4Mv10sLJe/Dwb14dD6lS6A9XvRbCRXUwm17NVH/w9mYS/oq7K0ONfbTtcGqdUcE
         08BlPUo9rSfnshYShvexqyrXyYNn2CM4XRNHGdOkMoPZZXtSioGpx5MUJzy0K/FPPqrr
         /u3Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138893; x=1796743693; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=pMv/b32u16G85jDy8Pu+8UhjqsziLaco4ezMPxxfJ5gV9rO9mpP4hOHS27ptonzkp/
         84DTkhKwi+bLp2wHYglziZNSpiwK3paR4BmpMuTaXjwIyktnMIO/u2zzqlZc0+R47OX6
         h/phWvdmM+SoiusyYVnSdMDGlui+waUYWVoDn+JrmanRLtSr624uZVZMyZzuj7jjsxw/
         I9O5A0huoNYyMSwTsloSWydiaPZhquyklAwhRy5zYmGywXe31XXSQgQcLpssi3/6puJE
         RRUZsHW8o2RsnyssCcPOQI0GkQEEBI0kXIW2K1uOQVPl5L9HUqZQCfaUDXw9ww29eY8f
         Oo/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138893; x=1796743693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=PIPUN5YtCq3rL8zXU2IguOKvW8lGfVTV0ZA++SstzU6vBhSXH7l73G8GL31EJ/RSVd
         NcikYD8x15SYRG1b1YA4dlU1/p3R2cjqDsH4AclQ7GfjR7c69qqIfkCyeBRVw6lUYLkq
         2zbEwhGstDM6oFKPe/IAgegS300ezPznHZMjIBllhtNa0Nj81wvlv1Ll6Y6CC44Tc6zA
         6DgK0b4VvvMZw5R1uuU4FpLIfHEvVepbLXI38W/sXXZYA2qh48Rmg7XTT2CVBgUXsOhk
         pcs1p9h8bIxEiAMr61gwJNPTOaQABbrpU0gT+Dxq2TcJ/a+XXE0z4omihGveoH9ZkGEq
         mgqQ==
X-Forwarded-Encrypted: i=1; AL+hErFMF3O03i/R3jMEF3FkHDaBMNrzPJYcHGdGA42wVhQKjyfXt1c3sp0KJethz2w9ioye7QqZdON3O3C7RMXc4qqX@lists.infradead.org
X-Gm-Message-State: APuU4Z88vcAuKiPk9xl9hwsmaD3v+RKfaVkDuio6Qg/ghYHyTfq9wV8K
	cH3tZevGBSfhe2bolY51OEED7H9BYBrQq0coMjyiX67zk5mJsgFI9HaF0bRrUuoPj4ka0mZ417f
	EasMNIX3uq6o4xl3gSmi0c15sY6wALvrNbGphTNWVxA==
X-Gm-Gg: AZFdTZdgTzsUkWhYPyJ3q5TuNLNELpKh9urOn+GNUB3WMclOA9GFePyQ6CigcO4P0Zm
	uNt0FvV3nWr/mKsiD2qJj4k88qLM8ujmiusT85HEjLbsM33vY4q/m3JUiXEUvSnsumdPazee7yr
	nL0I7K+Eys2xCaHyho+WL/JcJN6VPad77g0uu+SNz7wxnx8xI/DYi3cdYiH1MFeqc6+WHfSYIGy
	dl5qIAQytp7sSsOYcBaJqv2OGwb+ozVFgiRa/c4DO8MWBdPrVdSxCtMaRTV7sPkvcw7UH7g68Oa
	0xSNKd1E+qM8psWuPb83jhSJp+SPQbFNNd7EeVbe9fPZiikyLaY3syjKcoZcw+hafSijxFHHQ9Y
	nR9TjDm3sdEgh+bkvXPw8fvaT57qUF9awQBvC2+fQ9niN0Od0AprpZqy+aGWIregICRP1j8U=
X-Received: by 2002:a05:6402:400d:b0:6ba:7ab7:b44a with SMTP id
 4fb4d7f45d1cf-6ba7ab7b952mr23247094a12.20.1796138893087; Tue, 01 Dec 2026
 07:28:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:01 +0000
X-Gm-Features: Aa3M54pxbxQcbnRE7MGmzr1WmY3px18z1ydVQxcy4qXzSrVj76vKdfCLI0nGHu4
Message-ID: <CADrjBPpzvtujE2PBEQgQgH1x8T3jvZ6q+Ot9RSHz7gsjvudKyQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs config
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_072818_084035_A193510C 
X-CRM114-Status: GOOD (  18.35  )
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
> Booting a gs101 platform with KASAN triggers a global-out-of-bounds
> read during UFS PHY calibration:
>
>     BUG: KASAN: global-out-of-bounds in
>      samsung_ufs_phy_calibrate+0x144/0x530
>     Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
>     Call trace:
>      kasan_report+0xb0/0x108
>      __asan_load1+0x98/0xa0
>      samsung_ufs_phy_calibrate+0x144/0x530
>      phy_calibrate+0x70/0xc0
>      exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
>      exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
>      ufshcd_change_power_mode+0x58/0xd0
>      ufshcd_config_pwr_mode+0xf4/0x1f0
>      ufshcd_post_device_init+0x2fc/0x4c8
>      ufshcd_init+0x12bc/0x18a0
>      ufshcd_pltfrm_init+0x200/0x3d0
>      exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
>     The buggy address belongs to the variable:
>      tensor_gs101_pre_pwr_hs_config+0x2d/0x40
>
> samsung_ufs_phy_calibrate() iterates through each configuration table
> with for_each_phy_cfg(), stopping only when cfg->id is 0.
> tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
> so the loop reads past the end of the two-element array into adjacent
> memory (offset 0x2d is cfg[2].id).
>
> Add the missing END_UFS_PHY_CFG terminator to
> tensor_gs101_pre_pwr_hs_config[].
>
> Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS ph=
y tuning")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-gs101-ufs.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index a15e1f453f7f..d4af94f3fed4 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pr=
e_init_cfg[] =3D {
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[]=
 =3D {
>         PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
> +       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
>
> --
> 2.56.1.839.g22a8290db9-goog
>


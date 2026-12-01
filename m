Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6C8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EHoj8i7O;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IAmvfXCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QWnWy8Zh+SfpztzUtxlzP6sc75EsMZr7Nhr5AgZBNu4=; b=EHoj8i7ObgnU9J
	GQKhcVY3Lfrson4dyfX114jIk5uG4v0Y1ow8w4MaDjSloW13M37lzi6PJaVtos9+nmqqly4yZve9v
	+TUYjTXXRffM0wSpn8Npt4FscsMr+tb2NOcBJJBh1eFe5m8g9SFnq6MzY5rRV/PlHjb46/4s3gx5C
	n2YnwA/qNwkIO/hgB+at5FR0RhkAITj0vQzKhiQQQgj+clVfMKNQH5r+laksCYFw4thduLheR/ag4
	QQ4kvDlp0+pw0rw3W7kM7izRDJ/yAKobjN9j0bZot2cNHacoMbvMwhj1erNESZpp2Ws53OOFaQRK4
	cbFxQrsstgcscNu8Tj4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPpQ-00000008YpO-2xAA;
	Tue, 01 Dec 2026 15:31:36 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPp8-00000008Ym3-0F5S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:31:35 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so13172262a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:31:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796139076; cv=none;
        d=google.com; s=arc-20260327;
        b=RehjMYLtA01bXDFESpHW45swDtUQaLs/4/sbeJxy2s1FXZ18D1PCxGEJsSR2szO7PT
         BeWOevy01gTSgtweonQZfgUEijW/OIFJD1pIIfUjbA7q+PPxTqF6tN2pSe2Q5ixU2VNp
         uknPcRr1g57MpklUQDGHDYa7RWOi46x/9fEXopPpyonrBQmWy5vWBn1NxJOYFqmfE+XB
         o1qesnzl4xN3YFtO55x7Infok9tDsJa1mzC628TVlfLbiMGP59/2K/jB2BibYOnmUAXn
         LkyVEQApsf5deEsLoQoWoenZHt7QJgOV372HhIYQkq4gXBU4283lXA8/Y6aGqrleYTSE
         1tvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWnWy8Zh+SfpztzUtxlzP6sc75EsMZr7Nhr5AgZBNu4=;
        fh=bhRlciCC3DmAZElHC5PUuDR3weuflag/XQigYCfKuO8=;
        b=IEp9w4rGGfwiIB1eDOwP/RJo88JiUcSrNblyMCwgruJ7LajnkcKte5CykluxNoNcuW
         OsAqh3cDhnyW03ZyGNPQ1zJlWZ9RgrPNTcR9z+jvJ9/VVlDFE8cYNe+GPp2VYzHgS+NR
         wi7hqILhdIaRGEUSnQLdjsvvWjvdcEDMdXQRoy3mb+nCB7pYsBySQxB7uZ/a/UNJqfGZ
         rcLvGsgIoi3dTpKUk9DgKcjkmny67aH13HTlowlHhSXgGq2FBtXd/FFDefcdO0PvMWd4
         7Xj4XYbWhNWwpimso3xkUIExUdZJjBkez+xtPac6t/yITeZz0CSlhSZc/J43mGnaGQXq
         +EHA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796139076; x=1796743876; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWnWy8Zh+SfpztzUtxlzP6sc75EsMZr7Nhr5AgZBNu4=;
        b=IAmvfXCETxftCwXVNDB8bFntTZxg3HQ7LLVfsuBthgsJ4gsIAKP05PW+kupgUwnEFH
         IZJ3HuWbJdsiCAlJRwSq6n0SUMVkjhnOnDB3ASOS5/wKV1PK9Dobu6hYvkNOjA/kv4hx
         84VCdoM55g1UMhrqSqrk3R2Iyly8HjTHXYXRx0DYpYYYZRJcMJNZVh8W54VeKA+wj4XP
         nQvtCzd6myjIn4CGHtsjojy1uim5+Pk7dpOa0k8umUsSbcTxDDFl6kglOQrNg9nzsXZ0
         uZdev5z4FSn4IzwthVopu9wHK8hGWWlREcZfKUVf/OfIV+iDt+/hHmzYn67h/V+0aSlH
         Nk4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139076; x=1796743876;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWnWy8Zh+SfpztzUtxlzP6sc75EsMZr7Nhr5AgZBNu4=;
        b=q/w/6Lt9L6wNT+9E03+bL0bgh8VPowjDL65MrAm+hNlqanSHawE1m7D+mt2fMJO8WN
         z0/RmIJDb22aSZ2Agm9Z7rN6XGcn5/OdwBuWBK49WE3gKDFDWmvv7tYmrmvAOgm/AZjH
         GTT9XSTBVoK6ts+l+d+Jl2cDF6PRUTKhb/zu337rt9HOH/n4kk5SREyfhBbFe8El5hMG
         lpZxcMX+wzRNIlRz0kaAvoQjNtmniWUo+NoiBOPJEM7Qx179ax+6/4RQqyJn04Qw0ftc
         yEtzxgpn7L3N2Tu6ixqSoJ0Q6TXCLoQ5b7YRom7O24Tnxw4vV9lDG++9IjDAz/5nHKvp
         nfLw==
X-Forwarded-Encrypted: i=1; AL+hErH1yPbBJVV5CT5/kXSQZZQ13PsjYb2icE3N9OSHXE9is+tKPecSanQtNXfQ6VNMf23ji/e0JcUKn2ts7QOJVZYE@lists.infradead.org
X-Gm-Message-State: APuU4Z/f8ue4Ai5YrY94bDiL/8l7HxraDe8XFCBrKRMkOPRQ98+6DLn+
	KvBmylnWlyvgPKsxLtuluWyAnHQZooD8BqRVFkiNiptN7Yf34YkUN5FzavfyXCM0LQLq/84NDel
	yzjNXMlyok8aQ18wOZmuznroQpIfgtuvd+C0hA4EA+Q==
X-Gm-Gg: AZFdTZdKGMCKRPfMSOKxtm8l2KS+OlQKRMyI17UCzUzhr9TDpUISFkKHufmIX/TU3ue
	bFZ8w8T51KjMxFMmv5hmsPgMZiWd+2yhcF2hSWm3WKhubrTumgPwQat4UbhZ4QEsibw5hbI68km
	kSv03euCbzwsuQYCc8XN+KO73Zw5koDcrHB0iLNyf12KJnVjAZADjUUjf/YVncdxO8EaIQyooCp
	i9jRJS9Y82jmBLCBffL/8k+JpAiq4366eOVVxX7aFvImVR3B2Zssm3HNIyLe/ENHxayiYwdp0l7
	Rs5rXcgii/AVGFIPV1Ia+/3ecJLOv5W319LnPXnXH+nhPxm1986Ey/sCVwRIo0m10qj4eIbR2EA
	DXmHFNJPYcXktFEsgDcxLvu/HwwrHV9AZ5IYGo8E8ntHPorMltsBqBhOgdnbp2r7M48g+yU4=
X-Received: by 2002:a05:6402:370d:b0:6ba:9b13:1726 with SMTP id
 4fb4d7f45d1cf-6ba9b131d60mr20116580a12.16.1796139075543; Tue, 01 Dec 2026
 07:31:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-3-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-3-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:31:04 +0000
X-Gm-Features: Aa3M54pjtXw6aj4t7Qi7OwRjFcqLpQRFcXYpQbqEw8NISkCa0DOOk_76CMYr6-I
Message-ID: <CADrjBPpRXokUgsQuKv+sLgw6kTz+5cZdfUwx9t2siWKQU8u2wA@mail.gmail.com>
Subject: Re: [PATCH 3/3] phy: samsung-ufs: use counted config tables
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
X-CRM114-CacheID: sfid-20261201_073123_860635_2D2C7416 
X-CRM114-Status: GOOD (  30.22  )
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
> samsung_ufs_phy_calibrate() and samsung_ufs_phy_notify_state() walk a
> table of register writes until they find an entry whose id is 0, so
> each table has to end with END_UFS_PHY_CFG.
>
> Nothing checks that this sentinel exists. Without it, the loop reads
> past the end of the table and writes adjacent memory to the PHY until
> it happens to hit an id of 0. The compiler can't detect this, because
> a table is just a pointer without a length.
>
> To address this, this patch describes each table using a new struct
> samsung_ufs_phy_cfg_table which annotates entries with
> __counted_by_ptr(), and replaces for_each_phy_cfg() and the duplicated
> calibrate/notify loops with an index-based samsung_ufs_phy_write_cfgs()
> helper.
>
> Compilers that support __counted_by_ptr() (GCC >=3D 16, Clang >=3D 22) ca=
n
> now enforce UBSAN_BOUNDS and FORTIFY_SOURCE checks on accesses to the
> entries against their count.
>
> While at it:
> - drop the unused sentinel from the non-iterated cfg[] array in
>   exynosautov920_ufs_phy_wait_cdr_lock() and make cfg[] static const to
>   avoid a 48-byte stack copy per call
> - fix the "atfer" comment typo in exynos7 and fsd.
>
> On arm64 (non-debug build), switching to counted tables shrinks
> phy-exynos-ufs.o by 96 bytes overall (.text -128, .rodata +32).
>
> No functional change intended.
>
> Note 1:
> To avoid copy-paste mismatches due to open-coding, add a new macro
> SAMSUNG_UFS_PHY_CFG_TABLE() to combine entries with their count in one
> place.
> While it triggers checkpatch --strict's argument reuse check, that's
> preferable to risking copy-paste mismatches.
>
> Note 2:
> samsung_ufs_phy_calibrate() only waits for calibration and CDR lock if
> the table for the current state exists, even if the table has no entries.
> ExynosAuto v920 and FSD have such an empty table for CFG_POST_PWR_HS and
> therefore wait for CDR lock, whereas ExynosAuto v9 has no table and
> doesn't wait. To keep this behaviour, turn the tables which only contain
> the sentinel into empty arrays to keeps wait_for_cdr() behaviour.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-exynos7-ufs.c        | 11 +++-----
>  drivers/phy/samsung/phy-exynosautov9-ufs.c   |  8 ++----
>  drivers/phy/samsung/phy-exynosautov920-ufs.c | 19 ++++++-------
>  drivers/phy/samsung/phy-fsd-ufs.c            | 17 +++++++-----
>  drivers/phy/samsung/phy-gs101-ufs.c          | 15 ++++------
>  drivers/phy/samsung/phy-samsung-ufs.c        | 41 +++++++++++++++-------=
------
>  drivers/phy/samsung/phy-samsung-ufs.h        | 23 ++++++++++++++--
>  7 files changed, 72 insertions(+), 62 deletions(-)
>
> diff --git a/drivers/phy/samsung/phy-exynos7-ufs.c b/drivers/phy/samsung/=
phy-exynos7-ufs.c
> index ea3951ca1331..44e8f71240e0 100644
> --- a/drivers/phy/samsung/phy-exynos7-ufs.c
> +++ b/drivers/phy/samsung/phy-exynos7-ufs.c
> @@ -29,7 +29,6 @@ static const struct samsung_ufs_phy_cfg exynos7_pre_ini=
t_cfg[] =3D {
>         PHY_TRSV_REG_CFG(0x04c, 0x5b, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG(0x05c, 0x14, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG
>  };
>
>  /* Calibration for HS mode series A/B */
> @@ -52,14 +51,12 @@ static const struct samsung_ufs_phy_cfg exynos7_pre_p=
wr_hs_cfg[] =3D {
>         PHY_TRSV_REG_CFG(0x034, 0x36, PWR_MODE_HS_G2_SER_B),
>         PHY_TRSV_REG_CFG(0x035, 0x5b, PWR_MODE_HS_G2_SER_A),
>         PHY_TRSV_REG_CFG(0x035, 0x5c, PWR_MODE_HS_G2_SER_B),
> -       END_UFS_PHY_CFG
>  };
>
> -/* Calibration for HS mode series A/B atfer PMC */
> +/* Calibration for HS mode series A/B after PMC */
>  static const struct samsung_ufs_phy_cfg exynos7_post_pwr_hs_cfg[] =3D {
>         PHY_COMN_REG_CFG(0x015, 0x00, PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_HS_ANY),
> -       END_UFS_PHY_CFG
>  };
>
>  static const char * const exynos7_ufs_phy_clks[] =3D {
> @@ -68,9 +65,9 @@ static const char * const exynos7_ufs_phy_clks[] =3D {
>
>  const struct samsung_ufs_phy_drvdata exynos7_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D exynos7_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D exynos7_pre_pwr_hs_cfg,
> -               [CFG_POST_PWR_HS]       =3D exynos7_post_pwr_hs_cfg,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_pre_=
init_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_pr=
e_pwr_hs_cfg),
> +               [CFG_POST_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_p=
ost_pwr_hs_cfg),
>         },
>         .isol =3D {
>                 .offset =3D EXYNOS7_EMBEDDED_COMBO_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-exynosautov9-ufs.c b/drivers/phy/sam=
sung/phy-exynosautov9-ufs.c
> index 00b8eabd3cf2..1a3c77a16cdf 100644
> --- a/drivers/phy/samsung/phy-exynosautov9-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov9-ufs.c
> @@ -34,8 +34,6 @@ static const struct samsung_ufs_phy_cfg exynosautov9_pr=
e_init_cfg[] =3D {
>
>         PHY_TRSV_REG_CFG_AUTOV9(0x042, 0x5d, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_AUTOV9(0x043, 0x80, PWR_MODE_ANY),
> -
> -       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
> @@ -48,8 +46,6 @@ static const struct samsung_ufs_phy_cfg exynosautov9_pr=
e_pwr_hs_cfg[] =3D {
>         PHY_TRSV_REG_CFG_AUTOV9(0x04b, 0x10, PWR_MODE_HS_G1_SER_B |
>                                 PWR_MODE_HS_G3_SER_B),
>         PHY_TRSV_REG_CFG_AUTOV9(0x04d, 0x63, PWR_MODE_HS_G3_SER_B),
> -
> -       END_UFS_PHY_CFG,
>  };
>
>  static const char * const exynosautov9_ufs_phy_clks[] =3D {
> @@ -58,8 +54,8 @@ static const char * const exynosautov9_ufs_phy_clks[] =
=3D {
>
>  const struct samsung_ufs_phy_drvdata exynosautov9_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D exynosautov9_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D exynosautov9_pre_pwr_hs_cfg,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov9=
_pre_init_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosauto=
v9_pre_pwr_hs_cfg),
>         },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-exynosautov920-ufs.c b/drivers/phy/s=
amsung/phy-exynosautov920-ufs.c
> index 7cf229b2b261..268d72b4763b 100644
> --- a/drivers/phy/samsung/phy-exynosautov920-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov920-ufs.c
> @@ -89,20 +89,20 @@ static const struct samsung_ufs_phy_cfg exynosautov92=
0_pre_init_cfg[] =3D {
>
>         PHY_COMN_REG_CFG(0x43, 0x18, PWR_MODE_ANY),
>         PHY_COMN_REG_CFG(0x43, 0x00, PWR_MODE_ANY),
> -
> -       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
>  static const struct samsung_ufs_phy_cfg exynosautov920_pre_pwr_hs_cfg[] =
=3D {
>         PHY_TRSV_REG_CFG_AUTOV920(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_AUTOV920(0x246, 0x03, PWR_MODE_ANY),
> -
> -       END_UFS_PHY_CFG,
>  };
>
> +/*
> + * Intentionally empty: samsung_ufs_phy_calibrate() only waits for CDR l=
ock
> + * after the power mode change if the table for CFG_POST_PWR_HS exists, =
even
> + * if that table has no entries.
> + */
>  static const struct samsung_ufs_phy_cfg exynosautov920_post_pwr_hs_cfg[]=
 =3D {
> -       END_UFS_PHY_CFG,
>  };
>
>  #define DELAY_IN_US    40
> @@ -114,11 +114,10 @@ int exynosautov920_ufs_phy_wait_cdr_lock(struct phy=
 *phy, u8 lane)
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
>         u32 reg, i;
>
> -       struct samsung_ufs_phy_cfg cfg[4] =3D {
> +       static const struct samsung_ufs_phy_cfg cfg[] =3D {
>                 PHY_TRSV_REG_CFG_AUTOV920(0x222, 0x10, PWR_MODE_ANY),
>                 PHY_TRSV_REG_CFG_AUTOV920(0x222, 0x18, PWR_MODE_ANY),
>                 PHY_TRSV_REG_CFG_AUTOV920(0x246, 0x01, PWR_MODE_ANY),
> -               END_UFS_PHY_CFG,
>         };
>
>         for (i =3D 0; i < RETRY_CNT; i++) {
> @@ -150,9 +149,9 @@ static const char * const exynosautov920_ufs_phy_clks=
[] =3D {
>
>  const struct samsung_ufs_phy_drvdata exynosautov920_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D exynosautov920_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D exynosautov920_pre_pwr_hs_cfg=
,
> -               [CFG_POST_PWR_HS]       =3D exynosautov920_post_pwr_hs_cf=
g,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov9=
20_pre_init_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosauto=
v920_pre_pwr_hs_cfg),
> +               [CFG_POST_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosaut=
ov920_post_pwr_hs_cfg),
>         },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-fsd-ufs.c b/drivers/phy/samsung/phy-=
fsd-ufs.c
> index d02742289654..316bab2c9ca0 100644
> --- a/drivers/phy/samsung/phy-fsd-ufs.c
> +++ b/drivers/phy/samsung/phy-fsd-ufs.c
> @@ -27,17 +27,20 @@ static const struct samsung_ufs_phy_cfg fsd_pre_init_=
cfg[] =3D {
>         PHY_TRSV_REG_CFG(0x04c, 0x5b, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG(0x05c, 0x14, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG
>  };
>
>  /* Calibration for HS mode series A/B */
>  static const struct samsung_ufs_phy_cfg fsd_pre_pwr_hs_cfg[] =3D {
> -       END_UFS_PHY_CFG
>  };
>
> -/* Calibration for HS mode series A/B atfer PMC */
> +/*
> + * Calibration for HS mode series A/B after PMC
> + *
> + * Intentionally empty: samsung_ufs_phy_calibrate() only waits for CDR l=
ock
> + * after the power mode change if the table for CFG_POST_PWR_HS exists, =
even
> + * if that table has no entries.
> + */
>  static const struct samsung_ufs_phy_cfg fsd_post_pwr_hs_cfg[] =3D {
> -       END_UFS_PHY_CFG
>  };
>
>  static const char * const fsd_ufs_phy_clks[] =3D {
> @@ -46,9 +49,9 @@ static const char * const fsd_ufs_phy_clks[] =3D {
>
>  const struct samsung_ufs_phy_drvdata fsd_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D fsd_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D fsd_pre_pwr_hs_cfg,
> -               [CFG_POST_PWR_HS]       =3D fsd_post_pwr_hs_cfg,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(fsd_pre_init=
_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(fsd_pre_pw=
r_hs_cfg),
> +               [CFG_POST_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(fsd_post_=
pwr_hs_cfg),
>         },
>         .isol =3D {
>                 .offset =3D FSD_EMBEDDED_COMBO_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index 5b6dca37b5a3..7b0c0afd16a4 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -92,13 +92,11 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_=
pre_init_cfg[] =3D {
>         PHY_TRSV_REG_CFG_GS101(0x354, 0x01, PWR_MODE_ANY),
>         PHY_COMN_REG_CFG(0x43, 0x18, PWR_MODE_ANY),
>         PHY_COMN_REG_CFG(0x43, 0x00, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[]=
 =3D {
>         PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
> @@ -106,7 +104,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_=
post_pwr_hs_config[] =3D {
>         PHY_COMN_REG_CFG(0x8, 0x60, PWR_MODE_PWM_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x222, 0x08, PWR_MODE_PWM_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x01, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  static const struct samsung_ufs_phy_cfg tensor_gs101_post_h8_enter[] =3D=
 {
> @@ -117,7 +114,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_=
post_h8_enter[] =3D {
>         PHY_COMN_REG_CFG(0x8, 0x60,  PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x222, 0x08, PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x01, PWR_MODE_HS_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_h8_exit[] =3D {
> @@ -128,7 +124,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_=
pre_h8_exit[] =3D {
>         PHY_COMN_REG_CFG(0x8, 0xE0,  PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x222, 0x18, PWR_MODE_HS_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  static const char * const tensor_gs101_ufs_phy_clks[] =3D {
> @@ -187,13 +182,13 @@ static int gs101_phy_wait_for_cdr_lock(struct phy *=
phy, u8 lane)
>
>  const struct samsung_ufs_phy_drvdata tensor_gs101_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D tensor_gs101_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D tensor_gs101_pre_pwr_hs_confi=
g,
> -               [CFG_POST_PWR_HS]       =3D tensor_gs101_post_pwr_hs_conf=
ig,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs101=
_pre_init_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs1=
01_pre_pwr_hs_config),
> +               [CFG_POST_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs=
101_post_pwr_hs_config),
>         },
>         .cfgs_hibern8 =3D {
> -               [CFG_POST_HIBERN8_ENTER]        =3D tensor_gs101_post_h8_=
enter,
> -               [CFG_PRE_HIBERN8_EXIT]          =3D tensor_gs101_pre_h8_e=
xit,
> +               [CFG_POST_HIBERN8_ENTER] =3D SAMSUNG_UFS_PHY_CFG_TABLE(te=
nsor_gs101_post_h8_enter),
> +               [CFG_PRE_HIBERN8_EXIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(tens=
or_gs101_pre_h8_exit),
>         },
>         .isol =3D {
>                 .offset =3D TENSOR_GS101_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/=
phy-samsung-ufs.c
> index 4f2db2ca83c0..49c69855f7ee 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.c
> +++ b/drivers/phy/samsung/phy-samsung-ufs.c
> @@ -23,8 +23,6 @@
>
>  #define for_each_phy_lane(phy, i) \
>         for (i =3D 0; i < (phy)->lane_cnt; i++)
> -#define for_each_phy_cfg(cfg) \
> -       for (; (cfg)->id; (cfg)++)
>
>  #define PHY_DEF_LANE_CNT       1
>
> @@ -45,6 +43,19 @@ void samsung_ufs_phy_config(struct samsung_ufs_phy *ph=
y,
>         }
>  }
>
> +static void samsung_ufs_phy_write_cfgs(struct samsung_ufs_phy *phy,
> +                                      const struct samsung_ufs_phy_cfg_t=
able *tbl)
> +{
> +       unsigned int n;
> +       int i;
> +
> +       for (n =3D 0; n < tbl->num_entries; n++) {
> +               for_each_phy_lane(phy, i) {
> +                       samsung_ufs_phy_config(phy, &tbl->entries[n], i);
> +               }
> +       }
> +}
> +
>  int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, u8 lane)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> @@ -76,7 +87,7 @@ int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, =
u8 lane)
>  static int samsung_ufs_phy_calibrate(struct phy *phy)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> -       const struct samsung_ufs_phy_cfg *cfg;
> +       const struct samsung_ufs_phy_cfg_table *tbl;
>         int err =3D 0;
>         int i;
>
> @@ -86,15 +97,11 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
>                 return -EINVAL;
>         }
>
> -       cfg =3D ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
> -       if (!cfg)
> +       tbl =3D &ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
> +       if (!tbl->entries)
>                 goto out;
>
> -       for_each_phy_cfg(cfg) {
> -               for_each_phy_lane(ufs_phy, i) {
> -                       samsung_ufs_phy_config(ufs_phy, cfg, i);
> -               }
> -       }
> +       samsung_ufs_phy_write_cfgs(ufs_phy, tbl);
>
>         for_each_phy_lane(ufs_phy, i) {
>                 if (ufs_phy->ufs_phy_state =3D=3D CFG_PRE_INIT &&
> @@ -219,24 +226,20 @@ static int samsung_ufs_phy_notify_state(struct phy =
*phy,
>                                         union phy_notify state)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> -       const struct samsung_ufs_phy_cfg *cfg;
> +       const struct samsung_ufs_phy_cfg_table *tbl;
>         int i, err =3D -EINVAL;
>
>         if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_ENTER)
> -               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_E=
NTER];
> +               tbl =3D &ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_=
ENTER];
>         else if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_EXIT)
> -               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_EX=
IT];
> +               tbl =3D &ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_E=
XIT];
>         else
>                 goto err_out;
>
> -       if (!cfg)
> +       if (!tbl->entries)
>                 return 0;
>
> -       for_each_phy_cfg(cfg) {
> -               for_each_phy_lane(ufs_phy, i) {
> -                       samsung_ufs_phy_config(ufs_phy, cfg, i);
> -               }
> -       }
> +       samsung_ufs_phy_write_cfgs(ufs_phy, tbl);
>
>         if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_EXIT) {
>                 for_each_phy_lane(ufs_phy, i) {
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.h b/drivers/phy/samsung/=
phy-samsung-ufs.h
> index f9680915545a..fd2dd9e19bcc 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.h
> +++ b/drivers/phy/samsung/phy-samsung-ufs.h
> @@ -10,12 +10,12 @@
>  #ifndef _PHY_SAMSUNG_UFS_
>  #define _PHY_SAMSUNG_UFS_
>
> +#include <linux/array_size.h>
>  #include <linux/phy/phy.h>
>  #include <linux/regmap.h>
>
>  #define PHY_COMN_BLK   1
>  #define PHY_TRSV_BLK   2
> -#define END_UFS_PHY_CFG { 0 }
>  #define PHY_TRSV_CH_OFFSET     0x30
>  #define PHY_APB_ADDR(off)      ((off) << 2)
>
> @@ -106,6 +106,23 @@ struct samsung_ufs_phy_cfg {
>         u8 id;
>  };
>
> +/**
> + * struct samsung_ufs_phy_cfg_table - register writes for one calibratio=
n point
> + * @entries: the register writes, applied in array order. NULL if the So=
C has
> + *          no table for this calibration point.
> + * @num_entries: number of elements in @entries. Can be 0 for a table th=
at
> + *              exists, but doesn't write any register.
> + */
> +struct samsung_ufs_phy_cfg_table {
> +       const struct samsung_ufs_phy_cfg *entries __counted_by_ptr(num_en=
tries);
> +       unsigned int num_entries;
> +};
> +
> +#define SAMSUNG_UFS_PHY_CFG_TABLE(arr) {       \
> +       .entries =3D (arr),                       \
> +       .num_entries =3D ARRAY_SIZE(arr),         \
> +}
> +
>  struct samsung_ufs_phy_pmu_isol {
>         u32 offset;
>         u32 mask;
> @@ -113,8 +130,8 @@ struct samsung_ufs_phy_pmu_isol {
>  };
>
>  struct samsung_ufs_phy_drvdata {
> -       const struct samsung_ufs_phy_cfg *cfgs[CFG_TAG_MAX];
> -       const struct samsung_ufs_phy_cfg *cfgs_hibern8[CFG_HIBERN8_MAX];
> +       struct samsung_ufs_phy_cfg_table cfgs[CFG_TAG_MAX];
> +       struct samsung_ufs_phy_cfg_table cfgs_hibern8[CFG_HIBERN8_MAX];
>         struct samsung_ufs_phy_pmu_isol isol;
>         const char * const *clk_list;
>         int num_clks;
>
> --
> 2.56.1.839.g22a8290db9-goog
>


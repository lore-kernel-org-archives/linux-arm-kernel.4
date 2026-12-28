Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F212606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 09:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=brfVVun+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dOz6McVU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=; b=brfVVun+nKgbTULGNRpGAnWSMx
	8M7rLV30MhX9JaGC3QpdrDBT/VETMzCZz0gW4VpQI6pzXpvXnFRJfY3sEd5jFom7M/YXNboul9Me2
	0ey4fWQYWgrqekpRFz6eqfI4W/qCd7Wj6uILFGRKRPnnUXNqfq6Gf3hRuL0IcC80TM8lJFpjCYJc7
	8mjhe/WTZlZpmmx72O7hxJKtkEoixhH2WfgwytV/ru7Y94KUW6nEAx2P4UVXMTkcN3Df/MvQDBnG1
	doTVyciaDZciuK2l1sGVKMTjafzvAECFhzeIgQMyeWsnZCLA1MaM1v+++ALt1piMCV7CJUOcZovbY
	ZtUJiHdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7Cx-00000001rrI-3Tiv;
	Mon, 28 Dec 2026 09:39:59 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7Cv-00000001rqM-37gK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 09:39:59 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2278767f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 01:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798450795; x=1799055595; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=dOz6McVUJoAGoNnOZmlsj9peS/asJNy51+lB6WcsAs8UHOSFIIG3/Lk4w1RSHNBMqH
         yseBewU3rqHKkYqX/1nJkga8j0hXIpzmaWOV7boo3XiEjlbaCS9jec+/QHkKciWMiiQf
         CUV5ZxTD09Xaneu2cn0ujNOg4bSTn1D8tOErAZHwhkIUlyQirW8yX0vnrEMJQcO67NR6
         QwasXWizl2Rf3NjPIHfzkhKT8+0nKRByjbYOlUpoo2D8pu3edEKlVfJxYAcOjy6Ksa8g
         smKSmgEorCca6oeH+7cOAFlKlHgIBb3Zp6Cilx6KSQGcaPFpUzi/Iy57r0AFWf2vA/+t
         iVIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450795; x=1799055595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=OcvWrumr34G0yWwq3OnvFjF03/eEUb2Vy2XuZI5xQcxipRKkjvOXOBvfWqgyhA1T/b
         FSDSfdx554yNiFaIVPm5Fm68UM7pOtsOtw9QlQzeITgM5xkqGKNnF2u9AYMIBsfk/t8h
         1adtsKLAQPIr/cEz/kJyuDy6jGiM4ffHEY/bRukv8u211UxrWrFMZZg0BDo6rFEjsSZN
         1td6zYUB3kPV/J7wmJUiJEp1ezmBWMBBa3mMzfJkAgM3/Oyfdqb0PH2xusmzalYy7TxJ
         nW5ply4TGkZlm8zMF0xM9ysEheWuHCBsmb80pZnQ6Jhxm3X9UtB7JGzxok5v8TVXnBJm
         sdzw==
X-Forwarded-Encrypted: i=1; AL+hErHwg55S8GNFWLMrNXmsczPv3lWmAanBO+GANcLlqI2A9x3wUwJSPa0YgxGBEhyGn/+uFeRzFJyujgQi4Jeni7qB@lists.infradead.org
X-Gm-Message-State: AB4q+uEBj4XtMOswCDBRCAPRWs6LNvrhVhKMBzawry9AnMCpeejja5mh
	qDSxBVH5olJRPAnd0/vDLIJGlTyDAfJuPJEHh9iZhJlTZGnAHx3uBP5AI6imQP282qo=
X-Gm-Gg: AZFdTZdS/NETuk5YjsnJVs7uxr122nyYrDuqi3sH2XFKnoJxQb4uJn40ZvkQlaaLeAJ
	jktwwfdsRACZe/YWBNU43z8Xj2lnmH0dt8XAooFZtHPG2Too3khTS8RXW2UdBHUCUOImN2luGz4
	v/frfQVHi54VoU/tuJozfWJ+xiLm1WANFJYldQMmkfWqsdGalEO5cbraYAlyOuJwoGQneAxcRWY
	WfoBURjbjdi0gyQHohOeiNWh5usAIhwTe5ejbRDLLIlcn3zSwMBx9J0WDArACa103JzFboRUDsX
	okHf9CpsO2ZdpIZ0Npps3XInuZA6RKIMIjSTbOkid19rlaRs/Sg6wS0zoymLDZ4QYzNNCp8JnJH
	+xk5ZvRRUPvG4V3/iEy1oQmdMEejtBZrvkgGjm6YMUR1Wl7UNiB65ecNp4vdZJ6IMaVjecMxbHR
	DwCrQlvonvcVk1Q2YEWBGmyttdTSzjizohBIrVl+h7xe25BRFqPXvcLCnfG39sqJ/EwYnbuhKqa
	YMFgxPy6v5riVkqLHegmM1NWW3yj0QfpFHwLYgfow9EIJq9gW1WqVMOVaNDg2nVCtA++7cVO5dl
	yehGr3nvxrhU2OZeeK1jpX8MHBGa/ct1tpHOgfmB02dcR3um8dplFrFQ
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr28859140f8f.2.1798450795465;
        Mon, 28 Dec 2026 01:39:55 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm33780540f8f.35.2026.12.28.01.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:39:54 -0800 (PST)
Date: Mon, 28 Dec 2026 10:39:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
Message-ID: <azItV8RIxpOd3SSo@monoceros>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="y4ae2uzs4oekwtnw"
Content-Disposition: inline
In-Reply-To: <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_013957_812147_B38A4F8B 
X-CRM114-Status: GOOD (  15.24  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--y4ae2uzs4oekwtnw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
MIME-Version: 1.0

Hello,

On Mon, Dec 28, 2026 at 05:11:11AM +0000, Cheng Li wrote:
> +#include <linux/mod_devicetable.h>
> [...[
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You're only using
platform_device_id form is and that is already provided by
<linux/platform_device.h> with less build dependencies.

As I'm working on removing <linux/mod_devicetable.h>, I appreciate if no
new includers are added.

> [...]
> +static struct platform_driver phy_meson_cvbs_dac_driver = {
> +	.driver = {
> +		.name		= "phy-meson-cvbs-dac",
> +		.of_match_table	= phy_meson_cvbs_dac_of_match,
> +	},
> +	.id_table = phy_meson_cvbs_dac_device_ids,
> +	.probe = phy_meson_cvbs_dac_probe,

Only aligning the ='s below .driver looks strange to my eyes. In my
experience such alignment diverges over time so better don't try it from
the start. I recommend a single space before a = as you did in the
structs above phy_meson_cvbs_dac_driver.

Best regards
Uwe

--y4ae2uzs4oekwtnw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyLmQACgkQj4D7WH0S
/k4tQgf/fn7kToPaw44iC92QuV3nhnbSRVWxIJJ84dv4zQJhpyNUIaNwiJO7l1lm
wbSKZRAkMfDJhFgN/gmIxV1BrXWG4BZndGDwsE6+KEzh4zLGTRr8+vd5CM5FJ+RU
S/BnHi0jyb09L6QmH36aK5Z/gFtDZyooD5wE2v959TBVLMaQ+JuyifTav0yz3ytW
gB3o6VfqC1GJWoxVe5A6npVLKHvnhAvccizfwgYshTKbdpbX6PIXMteOW0ySnhVM
HC3fydp76VJBOo0NVXLMOIcoro900mowp+jRFp1UQIEP94sRnjvbAsJSZtnnt860
7xWiZr9rlWp+PxXlKrwy5fx51SMhjg==
=S/ZR
-----END PGP SIGNATURE-----

--y4ae2uzs4oekwtnw--


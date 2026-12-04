Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F22606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzsAv7bH;
	dkim=pass (1024-bit key) header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b=csiG6JLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O5z2wV5Ty/xbg8KGA+rQ7mHe48VFtBheusAy5f2olkw=; b=WzsAv7bHV8LC/y
	Xd8GmLWtbQbvqjWVBDyKw2UP2fciZQQcUBol5r7pYr/Q8f6trv51Tnv/nUF/FgaicLL3HoqYqcXsZ
	pmh38u9Rnw/5JacaTq+/m0qY7h6miMbyXhB6JNFdx0gUz+78cmxPjbCO4Rjs/DAR+ug+Td3WRvmjG
	FPBi4qSj5f978FBuk2BZABrOIQtJzG4GrnQhiLt7kP1va6LbqqM1/G3PHIZhO3M83TvjMsAPq2stw
	YaoIQF1QWg0fB7NXExB/GQ/pcDDhbBV9zLjWL3dJZ9D1fteuWuBsjdTcgNgS0V0HyseQBCht1w/n2
	pe10gkO6Kab1TVX2h8Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUVQ-00000000eXG-0I4G;
	Fri, 04 Dec 2026 14:43:24 +0000
Received: from chaosmail.tech ([77.81.229.115])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUUz-00000000eRr-2hoN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:43:19 +0000
Received: by chaosmail.tech (Postfix) id 0D0761C312D;
	Fri, 04 Dec 2026 14:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chaosmail.tech;
	s=mail; t=1796395374;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O5z2wV5Ty/xbg8KGA+rQ7mHe48VFtBheusAy5f2olkw=;
	b=csiG6JLEd9cJTC+fo2NqaK2aCjgbG+Lp1Tl37HFlMU+2lRoimjJPsZ9w9NS4fCJO6KtHlS
	FYrQlnOiPRbqvl4BnKcYI3mIavGB5L858vi1QuK8F33RHfqk55oEp1KwY+DhgRHkTrOfg1
	6Hi/Mhs7E/WCL30+ZVfQFhGHp9tWUo0=
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in
 macsmc-power
From: Sasha Finkelstein <k@chaosmail.tech>
In-Reply-To: <20261204131619.5059-11-atharvatiwarilinuxdev@gmail.com>
Date: Fri, 4 Dec 2026 15:42:41 +0100
Cc: Ihor Odainyi <pv4k@odayny.com>,
 Antoine Sidem <sidemantoine@gmail.com>,
 Aditya Garg <aditya.garg@linux.dev>,
 Andre Eikmeyer <dev@deq.rocks>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>,
 Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>,
 Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>,
 Hans de Goede <hansg@kernel.org>,
 =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Sebastian Reichel <sre@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jarkko Sakkinen <jarkko@kernel.org>,
 Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>,
 Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>,
 linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org,
 asahi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org,
 linux-pm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-11-atharvatiwarilinuxdev@gmail.com>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_064307_905394_747F5BB0 
X-CRM114-Status: GOOD (  18.21  )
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Dec 4, 2026, at 14:12, Atharva Tiwari =
<atharvatiwarilinuxdev@gmail.com> wrote:
>=20
> Make macsmc-power work on Intel Macs, as a replacement for
> acpi-sbs. It exposes a lot more sensors than acpi-sbs, such
> as voltage, current, power, temperature, charge and health
> info, and also the adapter state.
>=20
> [...]
>=20
> +#include <linux/acpi.h>

I do not see a dependency on CONFIG_ACPI. And it should not have one
anyway, AS does not need ACPI.

> +static int macsmc_battery_acpi_read(struct apple_smc *smc, smc_key =
key, int *val,
> + int scale)
> +{
> + int ret;
> + struct apple_smc_key_info info;
> +
> + ret =3D apple_smc_get_key_info(smc, key, &info);
> + if (ret)
> + return ret;
> +
> + switch (info.type_code) {
> + /* 32-bit IEEE 754 float */
> + case __SMC_KEY('f', 'l', 't', ' '): {
> + int flt_ =3D 0;
> +
> + ret =3D macsmc_battery_acpi_read_f32_scaled(smc, key, &flt_, scale);
> + if (ret)
> + return ret;
> +
> + *val =3D flt_;
> + break;
> + }
> +
> + /* 3.13 fixed point decimal */

Is Apple actually using every single one of those formats?


> case POWER_SUPPLY_PROP_VOLTAGE_NOW:
> ret =3D apple_smc_read_u16(power->smc, SMC_KEY(B0AV), &vu16);
> - val->intval =3D vu16 * 1000;
> + if (power->smc->is_acpi)
> + val->intval =3D swab16(vu16) * 1000;
> + else
> + val->intval =3D vu16 * 1000;
> break;

This pattern happens way too often to leave open-coded.


> case POWER_SUPPLY_PROP_POWER_NOW:
> - ret =3D apple_smc_read_s32(power->smc, SMC_KEY(B0AP), &vs32);
> - val->intval =3D vs32 * 1000;
> + if (power->smc->is_acpi) {
> + if (power->has_b0ap) {
> + ret =3D macsmc_battery_acpi_read(power->smc, SMC_KEY(B0AP),
> + &val->intval, 1000000);
> + if (ret < 0)
> + return ret;
> +
> + val->intval =3D -val->intval;
> + } else {
> + ret =3D apple_smc_read_u16(power->smc, SMC_KEY(B0AV), &vu16);
> + if (ret < 0)
> + return ret;
> +
> + ret =3D apple_smc_read_s16(power->smc, SMC_KEY(B0AC), &vs16);
> + if (ret < 0)
> + return ret;
> +
> + val->intval =3D (s16)swab16(vs16) * swab16(vu16);
> + }
> + } else {
> + ret =3D apple_smc_read_s32(power->smc, SMC_KEY(B0AP), &vs32);
> + val->intval =3D vs32 * 1000;
> + }
> break;

Please put this somewhere else and not inline

> switch (psp) {
> case POWER_SUPPLY_PROP_ONLINE:
> - ret =3D apple_smc_read_u32(power->smc, SMC_KEY(CHIS), &vu32);
> - val->intval =3D !!vu32;
> + if (power->smc->is_acpi) {
> + if (power->has_battery) {
> + acpi_status status;
> + unsigned long long adapter_status;
> +
> + status =3D acpi_evaluate_integer(power->adapter->handle,
> + "_PSR", NULL, &adapter_status);
> + if (ACPI_FAILURE(status))
> + return -EIO;
> +
> + val->intval =3D !!adapter_status;
> + } else
> + val->intval =3D 1;
> + } else {
> + ret =3D apple_smc_read_u32(power->smc, SMC_KEY(CHIS), &vu32);
> + val->intval =3D !!vu32;
> + }
> + break;

Same

> + if (smc->is_acpi) {
> + props[nprops++] =3D POWER_SUPPLY_PROP_STATUS;
> + props[nprops++] =3D POWER_SUPPLY_PROP_PRESENT;
> + props[nprops++] =3D POWER_SUPPLY_PROP_VOLTAGE_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CURRENT_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_POWER_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CAPACITY;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CAPACITY_LEVEL;
> + props[nprops++] =3D POWER_SUPPLY_PROP_TEMP;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CYCLE_COUNT;
> + props[nprops++] =3D POWER_SUPPLY_PROP_HEALTH;
> + props[nprops++] =3D POWER_SUPPLY_PROP_SCOPE;
>=20
> [...]
>=20
> + props[nprops++] =3D POWER_SUPPLY_PROP_STATUS;
> + props[nprops++] =3D POWER_SUPPLY_PROP_PRESENT;
> + props[nprops++] =3D POWER_SUPPLY_PROP_VOLTAGE_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CURRENT_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_POWER_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CAPACITY;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CAPACITY_LEVEL;
> + props[nprops++] =3D POWER_SUPPLY_PROP_TEMP;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CYCLE_COUNT;
> + props[nprops++] =3D POWER_SUPPLY_PROP_HEALTH;
> + props[nprops++] =3D POWER_SUPPLY_PROP_SCOPE;

They are the same picture




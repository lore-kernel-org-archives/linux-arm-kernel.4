Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2D6606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 13:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U4oaZPVJ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EO27054L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=; b=U4oaZPVJbYkGN4UA60VJoVE6ZS
	9/kLWDf90InFCAfhNx30YBdtm8CuMbFafBqCZLUbicSMEYAogrg8VHZ5a+VDb3e+9ln/W2MVqjzpS
	j1/lLWOyjgg7lhGEt1Al4UBaMTbxLpbG/QnIMbYttaM1eGzs0V6sczk4uKIiUyoOQTVbrEyAieQZZ
	Hokj/4s5jSHlpXskOolRmkFKU3PXJKL4OnJBxH5PR2uHnhzjNB4vkVMLTYpo175BnF3Xsvjf9u8vz
	7uvr/EuVKwto2utTq3KIly8VPUnhDSWWtaKY8b27Du6z8rrh/bxv9sLnAybOU/AUb7cEQy8XpR4kM
	rh4P0fLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBB5-00000002PUK-3wzf;
	Mon, 28 Dec 2026 13:54:19 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBB3-00000002PTd-2WHH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 13:54:18 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1206223f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798466055; x=1799070855; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=EO27054Lcdwww30stJBipUiwqSPOhmxS97o2eoDmH0m3B7J4w+d7wRRB2884jPamPD
         qGSZyei5oce04z2uqd1/wsj1u+Rwg4OucGAAovH7L0WEN/WPlaNbs+AG/GRaWMY2tyGp
         1l1GjUA/KiSmZzeAao0p4aMqOMz04scAWQ8LRZw4i2Sd8ODro00mUcJI5gLy20iCV6/o
         nch8EccUm7BKEt7Jm1yCtnMkS5KL1s4JvD/kvJYrMNi6nNeYNEpZFGX89phdsNauT3Kb
         OXS5JwAuTIMfS1nbbpA5G6ll4cbmsKvMedPfi+awFpXqBVvl68tgYhznRTxjhAwvB/D5
         Jq5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466055; x=1799070855;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=TR14fygQvK+3uTQnCk0bp96OBFbLTZPSC1e/Xy/mYbdc3eDQPj3/X5u2sg1GwiJc8V
         RgWmc2Mv94zIXVeTByNKaby2EfJQEslPl3zHFDdfYAMVy/nhAJSnSYZr1Mdc/j8HsX2a
         ktSaTv2yx/RiOl34Sk8X6/rAnfNbmOLPv6DMDETIbdnenhFCoaib5qaW8WJcc4p2bd1r
         b/S+JHwi11E+5+Gv/dr3LVepEiDNKVYMioGXomAPlVAADedehqmVnndbcB90JisOpvuo
         6kaWzt0lU+8p9O1GIp9qDdhG5nUytzfwPKGoruRkFt2qMn1CDvc/w+drwan1P/tos4v7
         r9Vw==
X-Forwarded-Encrypted: i=1; AL+hErESOUKqvPO0V13pCQ/doFLz99nilwugKhMeB2R5gT4LjnLgkC7U56GHyny/DrV//MJroHb6gObJQthPgmWxIGo0@lists.infradead.org
X-Gm-Message-State: AB4q+uGgCtpZcUeABVqeYq5twraSdZk9/F7c8JBinSp/84yjK8b5vcfV
	GSI3INzPPHBzlEDwsCYY2oh+oXJcG3lqEMBZ9IG16yHnD9tL2GV6/4HyNBD3BIPuh3M=
X-Gm-Gg: AZFdTZcCqpfgdHXFxYvIS8gfanDaeoYtag5PYixeSQWWaDy47NKqCqGfH64s3jmIqwu
	t4rqYfyCPxhIGqkEkBhruqccPNjpVM0qDkFT9E968PWsxMeVb5lOGv24tFHzOMJntRWRSehN4Vf
	1w36E6/hLFK3WMYQNG+H372JIQAO6R7YIfICque7b7WKGbswut1P8h/ZB7umQ3rjh9cTdvLAnSK
	dSOKyTy25FLD2SnFi3/a4DL1zE8HmZZQ8rEMANvTDjyimaZJBrZMcILbKGtuKHDHZ77nBSmp7aZ
	9RQmLqYYutGEIbmJDGeoecbV43mmcqGsxzpa0EoCT919AU7GlJ3xc3RwzScJqa162DD4tSuOBxm
	SrEgdn4Ph2kbCS1bK/Lsr4q/08KVtNXyujhPx/+Z6x7l9eJferK0ElcUBfOwdPkrkysY3pLrQfP
	DVAhC28+MASw17faLejmLMymAsNTnq4TmQzYv3T9enkVCQbQcrLunbv3V5+pQHxW+KIXSTWTj2P
	X99L3Fov1oHxvGmXVuknECPbYhuNZnQytbgiuKdk0KNu4bhxo14luyVutM3e1AGsb0KDTCJJHxL
	jn8HioMcG/pmlURcDtYtC1kA3B2scfgoxCoxlaK058/sFI0+YWH+E+s=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr30751330f8f.33.1798466055328;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm5295185f8f.22.2026.12.28.05.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:14 -0800 (PST)
Message-ID: <c01a73f9d3cc4600983ac14620982d3f0b541b7c.camel@linaro.org>
Subject: Re: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,  Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Marek Szyprowski	
 <m.szyprowski@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alexey Klimov
 <alexey.klimov@linaro.org>, 	linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 	linux-pm@vger.kernel.org
Date: Mon, 28 Dec 2026 13:55:05 +0000
In-Reply-To: <20261228-radical-important-badger-830dc6@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
	 <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
	 <20261228-radical-important-badger-830dc6@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_055417_688889_68997368 
X-CRM114-Status: GOOD (  10.11  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Thanks for your review!

On Mon, 2026-12-28 at 11:35 +0100, Krzysztof Kozlowski wrote:
> > @@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *=
domain, bool power_on)
> > =C2=A0=09pwr =3D power_on ? pd->local_pwr_cfg : 0;
> > =C2=A0=09err =3D regmap_write(pd->regmap, pd->configuration_reg, pwr);
> > =C2=A0=09if (err) {
> > -=09=09pr_err("Regmap write for power domain %s %sable failed: %d\n",
> > -=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 domain->name, power_on ? "e=
n" : "dis", err);
> > +=09=09dev_err(pd->dev,
> > +=09=09=09"Regmap write for power domain %s %sable failed: %d\n",
> > +=09=09=09domain->name, power_on ? "en" : "dis", err);
>=20
> Your patch #2 seems to change it, so that should be squashed there. I
> wonder why I did not suggest it earlier, maybe the patchset had
> different layout?

Patch 2 essentially just moved the existing pr_err message. I'll move
this patch here to earlier to avoid touching this line twice.

Cheers,
A.


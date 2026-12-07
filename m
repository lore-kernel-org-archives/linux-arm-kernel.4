Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC790606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=crfHv8i3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cC7dLG7c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=; b=crfHv8i3uAnDd8
	BP/BigVi9aIVdbm52HWH6h6iG8YM2kFcKi0ADOLli+/dNsOSHL+6Q/DEVnyKOwM+kezzRKzUTkHYh
	92KbKOe7rdXFF34PGeVPCOgtThs4Thh6gfj0gp1+cpPZbbirytTOtEZUTmc8xHfPbrNsDPnas84wh
	GdaMxmqeZ9JNPZspxV3lrxezHwIVraHVrizAO3lot9s/rV/P74dgdAt9lkq/mZ0xx3RDv3FKchfVH
	q/UvCqOtXk46v4DIkt/kYrosSljl+1oKTSHVwfcaSeQ8LYUCzqz+93ZaHFO2PafZ24xHJvPO4O2s1
	ppe3avoAxDgv9ruXhGNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadJx-00000006s5l-1asd;
	Mon, 07 Dec 2026 18:20:17 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadJu-00000006s5N-2Sdy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:20:15 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1197238b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:20:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796667613; cv=none;
        d=google.com; s=arc-20260327;
        b=dvZnKDWdwJDd1XlklDWUJFAbRhVowNFZ4OAyUSfwbObG3dUaKOc445t9FIIuADMYvc
         q1KC3byEkZqrfE9ZPBqzW0TY+UMNpOnmwQ4DClfnYXtcJ8jLOPgPIk0MQRf7gVJ9zC4I
         W+Q/yh1sToAtYyH3pq+vM9+juUbjdCmnH9Ne2uZH+FLsgf7kfPYDrlJaakj94/PIp621
         qGR4kEhG/kfVEkUzsc4aLzeFYccYwVw/6nhJpNx/kQxKBdf6LcSg1FNGRvzmpUR7Veo0
         USdg2W4Sz5vWY1U94+PjO0h+XG/ug2UEeq760pvmHnUoD1dA3ERpYL5wZglZSkvJMmFJ
         u18w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        fh=ih4nhXMWxeRofUuw73uh/VYJCGgTuJfAiFtS0cV2Kr0=;
        b=EwCKTgqfgWGmjiVU37td6D0Hxog1JskcJVg0FGz46mjDarCO63EfCyYDyQIyNlYgQp
         az6qL4V78AdIKZ63mgqjKM7CjE7cVwdSilmPYqTuUVY5LjYrxqwhu9yBhSgy6i3UZjP2
         U924mOohLUtDb1tyHcp48e1CKXfBLq1i8wbeuI3TtEiQ9d6Q9RTq6+q+Iv+jGLYhfFMw
         P/d8wvMFmBNS4k3y5dICAQziwOThPusV/GxqwDrX3Z0v1FM8D5E/7Ocs5QXP1ymtAZ5m
         TMWU90vx7EcIttfTsY04Fs9TKB1NXo+Osggu479aIVTq6pmTce9YilrnP9KEtulXq8ge
         YLXQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667613; x=1797272413; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        b=cC7dLG7cuj7641h+2phaGh0kUGPgmyN8KJsh/y0nChNkYY+dUKxm966Bk+aqJjuKfY
         oEaq8xSNXfdUGFxQZGkjxYwaQGGIKde3A0zVuCfw4QIUN9qsLEFKbFHhmNbaUYR6ZpMm
         5skD44OFuc9mqv/gR+NMrLxumOtJXOCBo6BbxVzzazHUWfzuGb3rF7VPMykNYFB98bFv
         jSOV1DmO7bsbteZ9b/KmF/VBCfQDmsbG+cFP42tJtVpyyMWDfATU0fliDo7qHoLz/NS7
         ImLIGtxTO0Fna+tcNcjJELe+Ir6DinUdV02UQ5LC+vpSsRTp8DLsErdTN5YSOZolLoQR
         3wEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667613; x=1797272413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        b=EsdRvs3h9g+EGWtguhOOvCX4HE2Ao1w7yNAzgbGLEBswdXmLVmjyTRsljObEBtVlaZ
         7U9PXpakLbCOXqy8rsqpDakUP8xTzw1BI6wlOGAi5n7HQsitnVMSwYle4rKqsp8gptMb
         gdjYJRfORIhWPWyf4iYYU9j71REu3OMrdcH5YBmsmWU9wX+KcQwekwn7pTs1QVAVpjIM
         iRrgmq/FhaexB6PG+vka2MIEp30IwFH0SZOe2I9RvtBbu1RIbLS0v3WNmcDYItDW+W3J
         cZ+JIswus/mnBIsC+dr4CFuv3AeVjrbU+PDdx+YgKPPsv/6Tw9s/tQS7OPABFj4T3dMy
         8quQ==
X-Forwarded-Encrypted: i=1; AL+hErHpAUfFC4JwRODqJb9D4BuiU7JaHtNLaqZATqDBXTpfiZDmofJe25+TW7tN50l8TwJDlAec2rhQcMmOTfXd7u3g@lists.infradead.org
X-Gm-Message-State: AB4q+uHsWN4HOeiFstwBH1r7R09TUy18wtrbncggFCbnCUNJGATFJhMA
	GNAmHj8UyWWuotAu3c7xjZlzkF4fPjaUGZjbXgw5S0+2V+5XgpP4RhBdMaAX8/BAs4rQlQPwKxR
	FbftBcnj5zOy/aL6URx2CrEEAmf9lnhk=
X-Gm-Gg: AZFdTZefeBpLb8Ugu4wXwncly6V3xJo4a8Q7cy5r4SA9ROGFszmgGkXo5t5SBWE0iMN
	Iu527OUlYwX1Fk5Zw+4Z19eaOP+Gkp7iU4S1Ot5Cj49ETvAWPuRQ2k7M0OSa6ElPl0wZjrQ77PC
	+NK8h7OAXe7LRSKYNp/BiieX+KC0RUd072pmCXxRFVdZa5xTtmIwWk1ITqClRXEbeZsSCidHanS
	791OLhYV9E//5vUklIzUUykkMZ5QD9rWHrWiRvxoB0UTFsCNnE4+IgVhGYsSG+RejcJKDq4Vinz
	H/oKVlSvjsmzDjQVrXyl4+RoUaT2INhMb14MPSJXYoQNpYnsARWIRGtnq6FWXvF1FfXB9BYtKT1
	OjCY1Wut+sK7m0ue20mQUOztkD/GyV9tmWU5ygkUCy5KiFJMnXqK70SfQljmMMzSS7HLosNwy3p
	jw/TJ+19rBg47x
X-Received: by 2002:a17:90b:4c4b:b0:3b5:7d1d:8847 with SMTP id
 98e67ed59e1d1-3b5e0699794mr9924827a91.52.1796667613379; Mon, 07 Dec 2026
 10:20:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com> <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
 <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com> <2fd9baf3-af58-4c9d-b904-55307b74f767@sirena.org.uk>
In-Reply-To: <2fd9baf3-af58-4c9d-b904-55307b74f767@sirena.org.uk>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 7 Dec 2026 18:20:02 +0000
X-Gm-Features: Aa3M54qc-ORreFIpUUrvgZMRr9NUvb5_Neql7B79VkjwEACVejePhMJjPnWGy4M
Message-ID: <CAAxh=ju9S4J_1DJgOBuk7yX4_M1vbV2XayLixb2p9=vsDk7xYQ@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Alistair Francis <alistair@alistair23.me>, Andreas Kemnade <andreas@kemnade.info>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_102014_658882_D2DE6EDC 
X-CRM114-Status: GOOD (  13.10  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:10:31PM +0000, Mark Brown wrote:
> That's
>
>    hwmon: sy7636a: read the temperature only while the rails are on
>
> Why would I take a hwmon patch?  I have no idea why I'm even CCed on
> this series.

It depends on 5f828ac25ef9 ("regulator: sy7636a: bind to the I2C
device directly") in your for-7.5, so Guenter acked it for your tree.
Otherwise I'll send it to Guenter after 7.5-rc1.

On Mon, Dec 7, 2026 at 2:10=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> On Mon, Dec 07, 2026 at 01:23:43PM +0000, Pablo Mazzini wrote:
> > On Mon, Dec 07, 2026 at 12:15:54PM +0000, Mark Brown wrote:
> > > defconfig updates generally go through the SoC tree.
>
> > Ok, I'll resend 2/2 for the i.MX tree after 7.5-rc1. Could you take
> > 1/2?
>
> That's
>
>    hwmon: sy7636a: read the temperature only while the rails are on
>
> Why would I take a hwmon patch?  I have no idea why I'm even CCed on
> this series.


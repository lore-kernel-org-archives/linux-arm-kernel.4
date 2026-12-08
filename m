Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBA4606A687
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uRyPUdnZ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R8IJsK06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=; b=uRyPUdnZIY1Hsf
	ch3pBmaWLhN63hAHHzF34I0Z/c+fJwV7C/tnmlOf0Ngh9+PHZwxtS+cczZJhIeVwP9G1+SnmNigqh
	l+P+mBKK4/PX8LZHpUkLsitQ/cmZaYkX0cBKrammd+/QeW9vxVaFVHOJ9DpMT9QShsCq0ajBD4gPo
	tfMuX0IywTsY8A6V+4VeyLNz/f3gj+ogsmH94ykfgoqZinhnZVTlpxvvGkBpXD23F2/xasYdlWecq
	iPMjcoDmsdNFS12qARU5gAuI6OE3MJQqmtbWL1bGknrls1IVyQnA5Wt2VCKWy5IoMKvcQUxZECz/6
	fzSiCpyitrTg6sA6iiOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavwx-00000009Bld-24ga;
	Tue, 08 Dec 2026 14:13:47 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavwt-00000009Bhz-3HyC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:13:46 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4a9be758734so3736411f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739214; x=1797344014; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=R8IJsK06fMgbZrwYJ6Zv0/A49nEOVlVVhBrlXXRlSvc6yl+fUWh+JtbkiE3ndrE8sM
         1w4bmg8o5OI0wfS+kqtlOwhIRzPvM9phRZ0ZUjkBIzcDnpkBy7v1SDFJs+uRegS5VV4C
         8sfYpqLQUMKDHEoSexajxWf68Gzleaa/DxQfkEGNWu9a/a9DqXJCDTPCrmgT1MZDH3Zy
         3ewKZ9FnXF8uyqfBTOrT++eKIRnyygXp3Kx4iUyAFPYd84XOPKReVIryt/TatGt5m94M
         Vi/MGgtQaRNQn7UCNdAaHmcu5KVaPDRwpm1OqmKbBaF24xNdKdA4NprMTQGAQlV8DTrT
         mLTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739214; x=1797344014;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=C4v7iqmecdkKVhQMwYd6O4/f3zlpLUZJ1HbqyblXb3mbC6eDr+Mg7G9soEAxmVMuNf
         uXhj8p5VY5wAS2s3kiL/WNuBKtOvzAgJC/HjvjJ5dCi/El6jxLIItyCmD5YAqXCKvH2+
         tkmvSXXaT2UGkTWE9K6TgMQoKdxnx5eEd9UJ5q7O4JfsRhs965u4S5whKL9JS06LYelb
         f6hg4HMyttd7RxlpZkSNeWhHxEqW8EGiwS8QGCapz0l/qkppUEN2Nzf7dL7mZhlJctqb
         lapbX1RuBlYKEFYZvV5pMV6JPJDKmyO2ZBJMFazlY2Pbj8QViXO/TaDM4i+VSBQq1Th2
         Cymg==
X-Forwarded-Encrypted: i=1; AL+hErEvgt7Zdx2rLX+80JOdyFWiSSRz1Wsh6/yvugSg5LKk0t2lVdbqNtsIc/15NP9NtmhKqgfcbY1TP+di37l6NX8F@lists.infradead.org
X-Gm-Message-State: AB4q+uEtzGy32nWWnCa/GfKWUZHgaC3TePVNKviiLvxJiDj/VcUc5utP
	3yP/FnJ/zo9rdmHuWjSgq+Rp0EkKskWlfrL5YOc5SJPeSD1q84ap8JzHx/1eh0uMPE4=
X-Gm-Gg: AZFdTZcYdLnnBFJ7/F+GhoJfnwlJ4AKWTRHiYpQblRPbZ+1mDoSaUlOy8J/opgl1EWo
	mDCbLbGMSPUCYHa1UuxZnYqaWZHQu2GSrfrx06nkQrYlXIevd/tpMf0hSLYhdlps3XcaoH2v8IA
	Bxeiv2pl+VnjnKJ1kGFv4RI5779sb0gI/CzfXPVPlh30ERWGYaxbyk2RtY0MT7B4/54BjrXS0tS
	GBXdMAwXfIB1UFnSnr1Q2mPwO25xPGgJIYnBla5UKskPleF6+l4nVZIw3CT33kgrFVHwshuZevO
	4vxqXbs7mWd2wJ2Wn3xX+u7VEHoGbVU4/qycPuQme1Aw1Tx2nMFmq9+dLHIF1MXbzkXKZfAto0S
	EtEqWo2iPZLKdo00n5bNWY3+FfcDJGtvapocHHEjVgf8iQxjjSGN0a8LtpfV6Sx7+C/29GZhmoF
	4Lzb0e9x4dJm8JHcF0ufmLa19/yITA27C0RSH8NDHN7qpns0REVD6diaiSAZgZX3GWuwHrgItlM
	MMrnUTJbSc6Xu4vSZDvWMg4oGSdjsnEbi9IH7Ybv13eAaLsU+eM9fihK11wMGrlDQcV0anLruuf
	SARDqAZ6UwZfLMd55A6o0Luw7jbKipqzsVTG/ckYpbZprbHIsh78ILI5ZUA3nkjfjGSBScpHgu/
	o8Hj3UaMaWflNTbadjjrRclzX3li/okW0HEDT2q5C3WiL5xFScg8dQpzDnUK7Ll2T3+y3ylFZSf
	iLBCOI
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr27455250f8f.9.1796739213871;
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm29803174f8f.46.2026.12.08.06.13.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:13:32 +0000
Message-Id: <DNFEW78WAR8L.18QG6EZI441T@linaro.org>
Cc: "Peter Griffin" <peter.griffin@linaro.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Alim Akhtar" <alim.akhtar@samsung.com>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring" <robh@kernel.org>, "Sam
 Protsenko" <semen.protsenko@linaro.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen
 Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>, "Jerome
 Brunet" <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] Initial Exynos850 ACPM support for exynos-acpm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>
In-Reply-To: <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_061345_017896_58C388CA 
X-CRM114-Status: GOOD (  17.42  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Oct 3, 2026 at 3:08 PM BST, Krzysztof Kozlowski wrote:
> On 29/09/2026 04:11, Alexey Klimov wrote:
>> This series adds support for the Exynos850 SoC to the Samsung ACPM
>> firmware IPC driver.
>>=20
>> The Exynos850 contains an APM co-processor that handles IPC messages for
>> clocks, power, thermal management, and PMIC control. While it uses the
>> same underlying ACPM communication machinery and protocols set as
>> the GS101, the exact implementation details vary between the two SoCs.
>>=20
>> Those protocol-specific differences will be managed individually by the
>> corresponding protocol drivers. However, a dedicated compatible string
>> is still required for the core IPC driver because the Exynos850 firmware
>> utilizes a different initialisation data base offset.
>>=20
>> First patch updates the google,gs101-acpm-ipc dt-bindings to include the
>> new "samsung,exynos850-acpm-ipc" compatible string and adds clocks
>> descriptions for clocks that can be controlled via ACPM or by Linux
>> directly.
>>=20
>> Second patch adds the corresponding match data, base offset, and clock
>> device name to the exynos-acpm firmware driver.
>>=20
>> There is a dependency for driver changes on clk-acpm exynos850 series
>> which seems to be accepted/merged:
>> https://lore.kernel.org/linux-samsung-soc/20260915-exynos850-acpm-clk-v2=
-0-ffad4a6b3fb1@linaro.org/
>
>
> I don't understand this dependency. Why does a firmware driver depend on
> clock one?

Sorry for the delay. You're right, it looks like there is no
dependency.
Originally, I thought that=20
acpm_clk_pdev =3D	platform_device_register_data(dev, match_data->acpm_clk_d=
ev_name
						PLATFORM_DEVID_NONE, NULL, 0);
and adding description of clocks in dt bindings constitutes a dependency.

> You do understand that mentioning fake dependencies only stalls the
> patchset? I would have applied it now, but because of this question, it
> will wait and due to conferences might miss this merge window.

Yep. Well, we have now more understanding what is going on with ACPM
clocks, which ideally need to be fixed to know what should be in dt
bindings.

Thanks,
Alexey


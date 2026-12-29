Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949C2606A689
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 10:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U6mBD3Wp;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=An53TzeT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q9/Wy2UyMhDJYcbzkufBOYk9wfAU9zTnRZRdP52qtmc=; b=U6mBD3WpXdHYSJ
	E5W2C/HSUONzqfProek4/YWAf3STy8msR1Xmfy6+c55vTD9FhNbLqpMNIHAOxv9Zxtyxjo4KKjHEe
	cWowdjgS5bLDyYaE0CG9V2dJl03sc55lcDcEQ0TWfixfbkgbooCj0m/pfUpeKuTb0MyBJmGJ8eeq2
	9yinivXrkvNCOEtPAD1UDzAM09Fny4atQQyRTdLmfwqE34gaITLKYnkO/pnjqyoGVkR3PSZFGRFVw
	2sw46ams4IBd2k2TJjiBo6zC89Qa0edoMEPdWzg2438GR9gwDCun+ibh8q59yoWc9zBEBTLqqBHaB
	7hyNSBpxUIznAeyzu4kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUka-00000003o5A-0Jmm;
	Tue, 29 Dec 2026 10:48:16 +0000
Received: from out-184.mta1.migadu.com ([2001:41d0:203:375::b8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUkV-00000003o4k-4AAA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 10:48:14 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Q9/Wy2UyMhDJYcbzkufBOYk9wfAU9zTnRZRdP52qtmc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798541289; v=1; x=1799146089;
 b=An53TzeTFDaK1v89GQdBeV4cEFqFMKVK01/vYaCJe4gjes2qK6rqf3mxPTn7NvpcOp2Ljee0
 2UwcEJwsTmhTKp+BiHgio8xWEH893kVBjmmxrPE0+rABdJM8TzU0eOe4iHo6Mt2Yd0wZGgS1sbc
 ExIMmf7c5tuB0qW984lAPVKg=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 23c489b187b79404;
	Tue, 29 Dec 2026 10:48:09 +0000
X-Mizu-Trace-ID: 23c489b187b79404
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 11:48:04 +0100
Message-Id: <DNX5OBUCC0OC.2HF0Q9BERU3S5@linux.dev>
Cc: "Sylwester Nawrocki" <s.nawrocki@samsung.com>, "Peter Griffin"
 <peter.griffin@linaro.org>, "Linus Walleij" <linusw@kernel.org>, "Rob
 Herring" <robh@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, =?utf-8?q?Andr=C3=A9_Draszik?=
 <andre.draszik@linaro.org>, "Tudor Ambarus" <tudor.ambarus@linaro.org>,
 "Marcus Ramberg" <marcus@means.no>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro
 pinctrl compatibles
From: "Luka Gejak" <luka.gejak@linux.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Luka Gejak"
 <luka.gejak@linux.dev>, "Trijal Saha" <trijalsaha2012@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-2-trijalsaha2012@gmail.com>
 <20261229-healthy-courageous-uakari-6a3bbc@quoll>
 <5B003C25-B525-4B15-ADDD-F5970A3671F3@linux.dev>
 <9491bbdf-4022-409e-90b4-4bfa57f3f033@kernel.org>
In-Reply-To: <9491bbdf-4022-409e-90b4-4bfa57f3f033@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_024812_558971_B92A9AF5 
X-CRM114-Status: UNSURE (   9.68  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 29, 2026 at 9:59 AM CET, Krzysztof Kozlowski wrote:
> On 29/12/2026 09:56, Luka Gejak wrote:

[ ... ]

>>=20
>> We used the names from Google's device trees. In zuma.dtsi the root
>> compatible for Tensor G3 is "google,zuma" and in zumapro.dtsi it's
>> "google,zumapro" for Tensor G4. I couldn't find a gsx01 model number for
>> either SoC there.
>>=20
>> https://android.googlesource.com/kernel/devices/google/zuma/+/eb90f286/d=
ts/
>> https://android.googlesource.com/kernel/devices/google/zumapro/+/23fcad2=
b/dts/
>
> Trivial search or Wiki gives you model, no? We don't take downstream
> namings which are completely different than upstream. You must align
> your work from downstream to upstream, so to GS101.
>

Sorry, I missed the model numbers in the table. We'll use GS301 for
Tensor G3 and GS401 for Tensor G4 in both the pinctrl and SoC patches.

>>=20

[ ... ]

>>=20
>> As far as I know we haven't posted the SoC patches yet. Trijal has the
>> initial Tensor G4 and Pixel 9 support here, including the pin controller
>> nodes in zumapro.dtsi.
>
> No problem, this patchset will wait then. pinctrl is unusable alone and
> there is no benefit in maintaining drivers which are unusable.
>

Makes sense. One of us will post the SoC patches first and we'll link
to them in the cover letter for v2 of the pinctrl series.

Best regards,
Luka Gejak


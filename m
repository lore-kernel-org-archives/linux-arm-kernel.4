Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8073A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 08:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uP6wqYUb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gfjs7LQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KyIfkAKjq9TXs3aeTLW8AxP9cTzeU3T2s0/E03W9rPk=; b=uP6wqYUb5uIwpOBXjh9stje1zk
	FoyJls97W3kbcoGAKJtaE9BJq/z2fBCaUcfD/abK3kjC/RKUT1hbMQKySL2eaNOAHKvU0l+XHnWZG
	vuko/EtEfSLEy7aRCLLE+JR0q5uiCqplu9jdfQP2kRtKIdnyaae4MaDTwJQ8epW9aW1xZsAyyv5X5
	UjGlN8IwPk0ozHjekXHr7jz/WTiU2gnDPoitDE/T24i+l4WW9UinmI7dg2ltOM5vHJs7zw2k13KsM
	RBCzAwqxlsoLu5kia//SaEazDup4eDInWkumQu2XGAERBeS67oxBrizjfjJd5Hpie4un+93qZA/XO
	QP8X6eTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBOT-000000072lP-0Yi4;
	Thu, 31 Dec 2026 08:20:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBOR-000000072lH-3t7D
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 08:20:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22C20605F4;
	Thu, 31 Dec 2026 08:20:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2961F000DA;
	Thu, 31 Dec 2026 08:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705214;
	bh=KyIfkAKjq9TXs3aeTLW8AxP9cTzeU3T2s0/E03W9rPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gfjs7LQ1lPcEBg3We0xHZtimj5HTEsng4tF3JenXsiFD17tMZocetImQcIX3uY/Aq
	 ixvtEzruEwwQPb4qMdoLxmLoMSDYXMckCuBZX+VYD11oOubkhsGzReoU1aEDz0QEzu
	 xhnPDAUsopLD6qG0say3RlYyp9yiuEdM0bZyChQ3kYiPe3da6DUY0TPU3qerEu6IID
	 WIwMz3/XlEnnKiaQgh+KYmT8lstMcDHXjUUkSMQfwcQfuRGIpI0pS6vgaGo6gtj34q
	 f1i0fltTp4k1iidvJojoqPqnerGSzNID2ykg/5baITVrXBZjsLoxR7IQmxhpkf2zqy
	 7Xc+c4/4TC3Vg==
Date: Thu, 31 Dec 2026 09:20:10 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 02/15] scsi: ufs: dt-bindings: add google,lga-ufs
Message-ID: <20261231-silky-iguana-of-philosophy-0dfa40@quoll>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
 <20261230-blazer-ufs-v2-2-e7a333deffb9@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261230-blazer-ufs-v2-2-e7a333deffb9@linaro.org>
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

On Wed, Dec 30, 2026 at 10:43:07AM +0000, Andr=C3=A9 Draszik wrote:
> +
> +  limit-gear-rate:
> +    const: rate-b
> +
> +  limit-hs-gear:
> +    maximum: 5

Compatible implies these two above.

b4 diff fails here, tried with dependencies, without, etc., so tricky to
say why review was removed. I also did not find reason in the changelog.

Best regards,
Krzysztof



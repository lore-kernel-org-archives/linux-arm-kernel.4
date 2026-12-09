Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338D1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OsnQZIRo;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NBFZf1YO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=; b=OsnQZIRooSpCabAPzKuMKWhXie
	clGk37tqXfDEAUCwNpbMxDAOQM87c5C660fub3P0RVS13MM6k/rt6FMKylw4myx8tLb7mTAow58bD
	aYdLP3eNJHTLyg59Z/Lk8DmaR9PJGX7X1ETjLljVeHsAfvp25+aSuVdVL2OEBJCuNKnTmxN3KkSCs
	Zqs1YK1yMXYdNajP3cugjpSvz3fYFMKFDHU0lEjmW9wRdLIu9Yu5J63ipToexEXMzWwJU5Iajjhte
	lRN5xssF2fdildvErZIBfZg33TE3dyEMEV575AAw6XvgCSCpD7H23eWkEAZbjWj8ZV12+KL75LfXG
	7TQP+fXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE0B-0000000BOMk-1X59;
	Wed, 09 Dec 2026 09:30:19 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDzc-0000000BOEy-3mBC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:30:17 +0000
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:f9a:93b4:6dbd:54b1])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 97C7020025B;
	Wed, 09 Dec 2026 10:29:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796808582;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=;
	b=NBFZf1YOdy2xgFRdQSJ+lJ3CFkCYca1/emE90mQwJn57IPGEtfB7ZjMvZXpE2wAmokQAgp
	Ja1p49NPAUatBOl250ZUKy2rrnqL9d+4bBLOXH3EdYiTHaOcr0Bh3coJ/jgj8UvQ8piEWS
	6BboQepCZDaPENsiJkcbVXPpRDl6BnIweU1rhNIQfjzsKoJOdp8WlDzhMjgJrVlGpFq3VQ
	cIg2t3VF3l3Q8lQ9WOw0DC5awTpJjd+w+epmVG2UUEVVpxgs6VmZcv3HRAPPEZmwJR1qwD
	6wsradW9RZLBDbw+4bObBigVqSoq3FFikTki+71XsgkrZl/CWIxWq6uigvG2dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796808582;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ykz7t/9cRHyuRyLxYoliIsrxq4uui0cLYCHMRtWcNhM=;
	b=Q2MVPgRZTKviYs0PlKB/EpiF0hRLdOrPGjBjKpat3J1tsyf7/3c2+RPABRD09IvERT2Syf
	noMNYeL7PXo/vUMIrP/vFq9RWOes6chk+Qc3hqEOZNrJ6MYGLANRJsIROfOL5d5+KV7Ctf
	mcB6Xs1TMzDU4CbLsI992lSAsZRQsDHk/NxFRZ5V8dKYthfGQ4jTG+pDuoBD+VTTPR7qb0
	5P4bXGpirGa9WkF3nVn8UEhAeAuXlAMiBvbmVvpZfhe4oyJFs0gpoJ6qxXTmZnA0qlBTfS
	pXfbPxdFprnnIY9NhhekK/vLfE7MJ2dmJ0YiCCJP56I729NKpOje4NAG2QemXA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796808582; a=rsa-sha256;
	cv=none;
	b=La/zADmcXZWy2fkD0DMUDeEhr3b2u38eP27ryHuECOaPecjkIwyl/SNg7CRFLvL7vbzQiz
	GZ3oLIDTpAZOj23hTf4Z7VVBbFDBXCQnKlJVoyfuVOwEBcgFSBe7ImKTWBmUjU/5wiDtTQ
	obf927NLt0AIC289QlDHKKTBzhquMZPMAQYoxqPhsk6W7lbK0kyD5NKxLAFXvmfzNJyWsw
	eJQFxCOkom/+x6SwzzK4eiPgg2m/qj4/vdj67D0FYrqYWdUhWT7l3bz9e7qGftgkyyTQWu
	q3A+n1SylHca1OZjpxjUX1XwA5BIDtg7AZTKozNeIwCgA4Wul4/yg/l31WEQfQ==
From: Freimut Diener <f.diener@pengutronix.de>
To: Francesco Valla <francesco@valla.it>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha
 Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Shawn Guo
 <shawnguo@kernel.org>, Francesco Valla <francesco@valla.it>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Marco
 Felsch <m.felsch@pengutronix.de>
Subject: Re: [PATCH v3 1/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Enable I2C level shifter
In-Reply-To: <179675526494.223001.11882690463236409236.b4-review@b4>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
 <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
 <179675526494.223001.11882690463236409236.b4-review@b4>
Date: Wed, 09 Dec 2026 10:29:42 +0100
Message-ID: <877bhipzsp.fsf@theta.mail-host-address-is-not-set>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013015_097931_AE33035B 
X-CRM114-Status: UNSURE (   8.34  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Francesco Valla <francesco@valla.it> writes:

>> Without the PMIC's I2C level translator enabled, probing the GPIO
>> expander fails with input/output error:
>> 
>>        pca953x 0-0020: failed writing register: -5
>>        pca953x 0-0020: probe with driver pca953x failed with error -5
>>
>
> I assume you are booting using Barebox? I did not see this with U-Boot,
> but there the board setup code manually enables the level shifter.

Yes, indeed, I encountered this when booting from unpatched barebox.

While including this in the respective barebox devicetree makes the
error go away, I did not submit a separate patch to barebox, as this
change will arrive there through the linux devicetree sync once this is
merged.

Best,
Freimut


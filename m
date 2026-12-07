Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCD4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BTDblTxv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eey1YvAJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7sW6TFYPgkRKm+ofE3omf/J00++kkV7jLHu98nwDEQk=; b=BTDblTxvr97h/WP7mzBsGZjO3Y
	WQYTT4ANA8UNf+SqmZsMy3lyBGR2If56zonU3mHVxqNn30zoFlIbSlMl4gtRSsvDvXNlRHXtSLvAm
	MX2Sz0kTpqIWJpNEK6EQ+Bkn3rpkq8IgilMlV6rfUe32EusiBu0l6ddfgJTU4+8gAxkH1s6RKSGyE
	OC7OiTIjNFHPwYfDFmkK+GwRwIOM/0tZS9M3ot0fsXs+BXzFxlmv/TzxM8J0TJdpdIE4OvL3bFL/0
	V0CBhkq+rGKr+Jrdpbj3bQHm+0PhXiFmwuTv86TvHIuY1j+qV9uRgk+ePKQ8fgV+u+gg++t8psiMf
	nqBhilqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPic-00000004YxU-3TvD;
	Mon, 07 Dec 2026 03:48:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPiW-00000004Ywd-37iA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:48:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9E3960DB6;
	Mon,  7 Dec 2026 03:48:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049861F00936;
	Mon,  7 Dec 2026 03:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796615323;
	bh=7sW6TFYPgkRKm+ofE3omf/J00++kkV7jLHu98nwDEQk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eey1YvAJCUOuXCD74wffvKpv+gO6aTe7m1oL/C8syylcN8J7XLH3raN7WaUPxgpNL
	 UW6LaxBHLQKUF92WtnfF/iSuei89B6bnZ4VFaYAUlim4rz1kcSlyJkx9bqg6MfetG1
	 1+JrkIgKot4w3dgCjuCxQmbddrj1iARY5Do2XRyIlM91yyIgt0BdzsI88NJMxeqH+l
	 MSEvu+kjq4kahoWbzNA87tkuiBaeX7tfVnrj7/YGzP/7r9UT/3/QwqcDe9sAvsfbTV
	 /l4M1371wf2g98eiFeV3Y1Gu5cuXwYJWzkYPv+Zxyu4UoR8QM7gkUKe0mPGTVExrtK
	 K2fLw1mTbyeBg==
Date: Mon, 7 Dec 2026 04:48:40 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v6 1/2] dt-bindings: mailbox: add Marvell MHU
Message-ID: <20261207-flawless-maize-koala-ed92b7@quoll>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203161314.150563-1-paul.cercueil@bootlin.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:13:13PM +0100, Paul Cercueil wrote:
> From: George Cherian <gcherian@marvell.com>
> 
> Marvell Message Handling Unit is a mailbox controller present in
> Marvell OcteonTx and OcteonTX2 SoC family.
> 
> Signed-off-by: George Cherian <gcherian@marvell.com>
> Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
> 
> v6: Make OcteonTX2/CN10K fall back to OcteonTX
>

Binding looks fine in general, however Sashiko has valid comments.

Best regards,
Krzysztof



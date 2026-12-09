Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995A0606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uvpIYK36;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J64keRNi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mIfllbX/EUXiqv2o8z82iODfbN6nkjBFRI/G+tOxeF4=; b=uvpIYK367ACEOvLNwPaBeH5Kpy
	Zt/nQsyU0wH/M2jq5W22OWfqgh+vrjE41+VZDFGjgx6yEkPF8CoYUm45TKH9ORhQ+Cak7xxaFL3u5
	aPknF9RFXKHbUVpJ35HHcAbxpJuJBJpNqAOZ+5MuvHJODr08+UMxMa3S52N3YJjtaFloc4ZsC0x4X
	y8MCFKzB1CZWza2mzqV/LLZG7NyQkc0SFUB0Y6pUvq3SkromCtBnRixugpKfAQU81Ialdw7Mgqyw8
	MDP0UfwoIpLNLk6KnX9m8bc8tBeRfL9GccfxmhyuHMLUIvUosAQNN46OfSPT3OvGR/8DJRiOyHhW/
	85wqW/6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE9c-0000000BQUb-0bfR;
	Wed, 09 Dec 2026 09:40:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE9a-0000000BQTd-17Ez;
	Wed, 09 Dec 2026 09:40:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 087A344206;
	Wed,  9 Dec 2026 09:40:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A031F0092B;
	Wed,  9 Dec 2026 09:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809201;
	bh=mIfllbX/EUXiqv2o8z82iODfbN6nkjBFRI/G+tOxeF4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J64keRNi3S7Hvf+63KbUhQtXWStDDdD7TK0qk0PdbvF6msmYHePGrfpridyv840IA
	 +XUoUs+skQDc1ywUwIECJ5EUEljafty95rBLz+4ZOpz8OmQdoft9a/xI69k7aE/PY7
	 Oj3injWd+wioLv/FsFeD+CyZqvVHi12D2rdulqkRbg36T/PwAO/mXlYtS/PM64yxRy
	 8gt4EJSnkViEGZTFJLfLZOB908bgV/nS549GDD4wPt+NouWhi9roAkOjJ92g529c4s
	 xzKF/iReFimNROsj32sPPkv7jCQ4+3Ne6gwnZvPA1oRXMBwUnJcDTRtuZKad81jt1I
	 kvJTj5pi3qavA==
Date: Wed, 9 Dec 2026 10:39:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 1/4] dt-bindings: vendor-prefixes: Add Mixtile
Message-ID: <20261209-lovely-coati-of-camouflage-2bfcff@quoll>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
 <20261208-rk3588-mixtile-blade3-v2-1-be24817106e1@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-1-be24817106e1@pardini.net>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:47:50PM +0100, Ricardo Pardini wrote:
> Mixtile is a manufacturer of single board computers and edge devices
> based on Rockchip SoCs.
> 
> Link: https://www.mixtile.com
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof



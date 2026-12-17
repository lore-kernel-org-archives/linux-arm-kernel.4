Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E8F606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rQIgJW57;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkpTHAC1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To
	:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ux0EGHPV4GtKSsrenZ/RW9iQRm12VI2P6Lagc8070uw=; b=rQIgJW57AC48PKVWdU0eNcooKg
	p1bYPF6sG5mfYw5A/RkcB1QpNHDfU7lpKWcm9i2I5heIMfvyvIObSXMahYet9K/BAfKbpzOJCP6Dr
	Djy7+oTTxl/0uj4+cEe3GwkM889ZX/y/8nYp4HcZpWJ9xqhFj/6/9DVdC7J5ZQbPYV5RDZwfG5/I4
	HiQ0OOz3QHCLY3VcqLlqys33RVGnpFST3wxIa9GBheo16Rn21UBNtt6cXspPDzEFkZu4N41quO2dx
	XaHo+qWuzO0Pe97ddUWVHLU96A4wqxbi/xAe0fFvA9Mgd0Qyx2+h94LVabIC/cTcZAQOQR3tGtssX
	/XhAScxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5tH-0000000FxXy-10L9;
	Thu, 17 Dec 2026 07:27:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5tF-0000000FxXh-3Z48;
	Thu, 17 Dec 2026 07:27:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D5D5605C9;
	Thu, 17 Dec 2026 07:27:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40C391F00936;
	Thu, 17 Dec 2026 07:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492421;
	bh=ux0EGHPV4GtKSsrenZ/RW9iQRm12VI2P6Lagc8070uw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SkpTHAC1Y98xcZrQBsw9nJ/AXXeaPkqaHPmZFgZBc16uXjkYAhNW5f6x9zgIvld8h
	 E9pBNQFjhHx1DtWU2pGLNTRmWZmDu1CpRNBkgKgv1yb+KyXXnghrbQwsqsWnDjEO/z
	 jSP2JvGpTp34f9Rb01Oviu5ggn6L4JLDTM/IVTuDl47UHt4ZFU8zILrZ98FdEBhYwv
	 tvxsy+IbPkqtEorNCFANco92lAQlTakS8twBOrOeoxnRhNvOu4Z8DgnDuNzM9G6g0b
	 Xo6I2Y5IT9sySYD9BOqd/3jYULZzVv5wgJstIhbvLRfcuQlbdRqBKlwA+uK0iMKAZ3
	 PPjUrINtUeeEw==
Date: Thu, 17 Dec 2026 08:26:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH v2 2/4] dt-bindings: usb: vialab,vl817: Limit the port
 numbers to four
Message-ID: <20261217-intelligent-burrowing-tanuki-459b7e@quoll>
References: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
 <20261215-h64-usb-fault-leds-v2-2-2ec9f8eb7b14@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-h64-usb-fault-leds-v2-2-2ec9f8eb7b14@iav.lv>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, Dennis Gilmore <dgilmore@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:22:00PM +0000, Igor Velkov wrote:
> VL815 and VL817 have at most four downstream ports. Limit the reg of
> the port nodes to 1-4, as genesys,gl850g and terminus,fe11 do.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof



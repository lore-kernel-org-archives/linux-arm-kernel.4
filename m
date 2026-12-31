Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3490B606A688
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dv5VbN//;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh02ErSa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=32OMUgHUDCvrNH0N5YNTGCz7YH51E7sLJhBhoPOnEBc=; b=Dv5VbN//lUqp5z6kpM3y6UXGK/
	UYwuqdLYsjZ4np7bocqeq640LrRFrPLeJVN4lG9iAtYsw5GsEHP4mlpE6FwuT2ucCMUPZxHLq6rrP
	FgRnXin39ncbV07ovvUh2l9dvNcdzIyS1imPGa/G62JQLETkKjimihfjNhLnuiKklgG3KunSUQxf3
	8ucILPwqeX8MsayZGFEwO99CRQI512KjHlU/Xb2V/rBEAp/6A6qU+obD36x5nBMrhw8cocE0MPds0
	Z8p8vrB6+OxgOm4zH+SfNB8Jm+UH5Pf00DfChyWovxu7yrWx0qeR8sTDz5Q9OGzDGQvUYnornRqdS
	2RzzuJDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjK14-00000000M5f-1IcW;
	Thu, 31 Dec 2026 17:32:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjK12-00000000M5Z-1eI1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:32:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D605C40311;
	Thu, 31 Dec 2026 17:32:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5CA1F000C4;
	Thu, 31 Dec 2026 17:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738359;
	bh=32OMUgHUDCvrNH0N5YNTGCz7YH51E7sLJhBhoPOnEBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nh02ErSaQex1+fFF6l2XJFRRMwYybzdt7xnng3ppBmAXgkTgu2kW5x7PQgLSoXMtK
	 0LNvHvvIHQs+saazQjxxR3a8XX8/sfHWkEl9Ie7KBOfiTEs84gQjLtlENQ7qpdYryq
	 g3TYngNFGQnq/OWsciEvb2ETFWo286Wc0C5BC3Z4hETOzUijTQ8cSpFlSSrXHcEv7h
	 QBH8+t7MWzELNBwINMc7QFVfbg2GpmcvCOka1sonKDrfL/W199rQYbcclAM8CQtmQ/
	 A452uBejuUvXdqzsCwJ8h0+wDXHmmEVBsvF+KqsSmG8ZgiGMZ7Q/B8DUVpKI3c3ayz
	 1z1GfKQP+UNcA==
Date: Thu, 31 Dec 2026 11:32:35 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Yating Zhou <tingsyscl@icloud.com>
Cc: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matthias Kaehlcke <mka@chromium.org>, linux-kernel@vger.kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>, linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 2/7] dt-bindings: usb: microchip,usb5744: add USB5734
Message-ID: <179873835488.519443.11491509014688878665.robh@kernel.org>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
 <20261231100313.16933-3-tingsyscl@icloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231100313.16933-3-tingsyscl@icloud.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 31 Dec 2026 02:03:08 -0800, Yating Zhou wrote:
> Microchip USB5734 is a 4-port SuperSpeed/Hi-Speed USB 3.1 Gen 1 hub in
> the same SmartHub family as USB5744, using USB IDs 0424:2734 (USB 2.0)
> and 0424:5734 (USB 3.0) with dual 3.3V/1.2V supplies and reset control.
> 
> Document the usb424,2734 and usb424,5734 compatibles.
> 
> Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
> ---
>  .../bindings/usb/microchip,usb5744.yaml         | 17 +++++++++--------
>  1 file changed, 9 insertions(+), 8 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F271A606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rgXx+FHC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQfSEIM/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ucz1ChEySR9y2b0XcmHa0n3R67TPt0g4bhraBbWmROU=; b=rgXx+FHCnC2aYxQtZrmZQtxu7B
	FxpI34/2u3D9djHbtwiw0WlcpOkYPgjxC2YWW22A8CacpSyrdDCueteFOxJYM7854YowcIUGOTGQt
	8c7tbFQ4wNYr9++CXkN6uUWL0oVQTSTCNd78Itbm8t9ggn+//39+buOc6wEVsdt5q2T5tqNiY9uSA
	Vnj3T/f0//Su9zFUyVj+w1B/lMElQgrBjFOJnDLTtTkHB22YEM5fPaFJJ1qX2gRdlpD9z3QWcPMWs
	6XMuJwKpY5xxTAVRExVF61+1QsiAvJpODnGYHYacKmwANT/W7Z+Q5wr8B7jKWBIvzRg1kYIEKbtN7
	azK5IZFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj1H-0000000BPHl-0fiF;
	Wed, 02 Dec 2026 12:01:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj1G-0000000BPHT-15yI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:01:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E48860CE9;
	Wed,  2 Dec 2026 12:01:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9597B1F000C1;
	Wed,  2 Dec 2026 12:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796212865;
	bh=ucz1ChEySR9y2b0XcmHa0n3R67TPt0g4bhraBbWmROU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bQfSEIM/yRFwlCRsZmFgOkF6oLzLBjuY8R64SX16FaLH2dpsNCXBLiY5YuHhJrBVq
	 WaQTG1mTrdnaA9zAgH7yQpKQIacTIVDQJAC316qCTSZ8OTGCFooQt4cZxCrTybkSw6
	 BrI0x1uq3WtjGxX6AcfnqD89FVQsQ3RFbVn59AV5AQXmhEWZ3cxA+B7nwtzizUt2Ze
	 h5X1r5TJJoUJNcKZh7pdqeJvS0hP3WI9MAqzYlkOetROaMN4J3r8pGfw4Hc5tCVByu
	 lVNuA1btYadAEdX7nCqGWu9yf7nPe6v6fs8MrD8PgSqOPYnNMGUA1UuIybRhjnvwsP
	 PBN/Mxfg+AmeA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Xu Yang <xu.yang_2@nxp.com>, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, Frank.Li@nxp.com, s.hauer@pengutronix.de,
 kernel@pengutronix.de, festevam@gmail.com
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 jun.li@nxp.com
Subject: Re: [PATCH v2 1/6] arm64: dts: imx8mp: reorder usb related nodes
In-Reply-To: <20260427082728.3641872-1-xu.yang_2@nxp.com>
References: <20260427082728.3641872-1-xu.yang_2@nxp.com>
Date: Wed, 02 Dec 2026 13:01:02 +0100
Message-ID: <xhkdbfqwf51tt.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xu,

Thank you for the patch.

On Mon, Apr 27, 2026 at 16:27, Xu Yang <xu.yang_2@nxp.com> wrote:

> Reorder USB related nodes to improve nodes organization.
>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>



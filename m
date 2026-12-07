Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FD6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YBE5wna7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQw5D5Sp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SHsa9zkYOzUzgEd2tM1KksE/+V8Vmp2UyPxTd5Gc8jE=; b=YBE5wna7fxgKVhTUKLrthCopEV
	C89G3+N58mqDqj8SSusK14y4e7/z5IbmC5IqM7gXJIoEOfQe82g3tHBGHf1dQIx6o9ikvrJZPn5pg
	DIhQVENmLxI/iQZ2R81FgjbcplpQrScp6LNsiJW3tAVDzDJgd/FJu8c6r4jAlL7rRmaHNamJd9pGD
	kimS/YNG9xPxacJsHMnalEsuI4+ogUp355pn7clmP+AFLXg83EZLi4KJBa0Xc+KMdLuh4WGImCa4f
	rfOAiwfgVEE98YAowvdjIX3UhorXSRbkVhjzDzuQGGcx9oWubLNVA8YGDcgNf3ccOOxmdi+oaAUcx
	Fy7hIF0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafBn-00000007Ctv-0Lhj;
	Mon, 07 Dec 2026 20:19:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafBl-00000007Ctd-1Z3o;
	Mon, 07 Dec 2026 20:19:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CBC4B62445;
	Mon,  7 Dec 2026 20:19:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9851F00936;
	Mon,  7 Dec 2026 20:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674796;
	bh=SHsa9zkYOzUzgEd2tM1KksE/+V8Vmp2UyPxTd5Gc8jE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gQw5D5SpSK7mi+lfGvwCPUT5xyV45cgMkDbXShGfDlIrG44c9nHXvZqqM4CQW/zRP
	 64guL+6RQn4TDG8KmBKmRZ7ip00HI5jGy0xaRtNjDX2F3jgONmneHwSrXQujUhlDDF
	 eZToO00JSN7UulnyPX6PCp/rTXynbeUpy4TvrbckyLayILvUvH9BbVehCmZAWyQaTd
	 oJTBEFPRsTdXsElbmxpCQGTb7kBJMBo1XLsXDNRd7InwbOmIqsjAh23dL8oY2DJm5Y
	 eaPOH1rqing+Fj3mMZ6wDgUS0TmdK3dhFdNIAx2WVgKO5laJb+zawUvra60uOp8reT
	 XzJiYkYhCYyDg==
Date: Mon, 7 Dec 2026 14:19:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org, linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7
 compatible
Message-ID: <179667479414.3130977.14918247818638496914.robh@kernel.org>
References: <20261129092810.146043-1-tanure@linux.com>
 <20261129092810.146043-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129092810.146043-2-tanure@linux.com>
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


On Sun, 29 Nov 2026 09:28:02 +0000, Lucas Tanure wrote:
> The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
> so it needs its own compatible.
> 
> On the T7 each port also has a small block of control registers that
> take the port out of reset and select host mode. They are per port and
> sit outside the PHY register range, so the T7 PHY takes them as a second
> register range.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
>  1 file changed, 40 insertions(+), 13 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>



Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E290C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWPEMcg4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ID+owkLz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Yf5IAGpwDY6WoWRNXbzOF9fBjwVkoKTRCiGbSW5W7I=; b=FWPEMcg4oqwsqrYQWKknpsaC24
	L7dnK30OqMw8jvUUyOKegWOIDwTlsRGprwKaZZNGKC6dmuZyYYPdh5IY40tih9P2BN4L+qnuZqc+D
	HfuCnCu+WqMCnD+n0aFhM3pgBPzr6uMx9XSPDwyi7K2jq9tw5uicsuABwrKwoKWQgkWr18PbDALz8
	M1oP1GdphBKNjy5VTvRfwTUgEZuHTmITYLIORy7zE1wrqQnBPS7KZXIx8aoAbjFDuayWNfWtIs65N
	wPJ4Yc5JrJGC0UFBCJiYLR8RSqeKDrzg1ZLrT3X0c+y4Aq1YBcvRw9XeSstrwLZBQOMeQAXOOt5At
	fqkb4WAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZaV-0000000E9Kd-1hVn;
	Thu, 10 Dec 2026 08:33:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZaU-0000000E9KP-2g1N;
	Thu, 10 Dec 2026 08:33:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78CA961B12;
	Thu, 10 Dec 2026 08:33:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607E71F0092B;
	Thu, 10 Dec 2026 08:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891593;
	bh=4Yf5IAGpwDY6WoWRNXbzOF9fBjwVkoKTRCiGbSW5W7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ID+owkLzJoHqkJ74bjXe0sXUDnquWSdiZLfDNVz0zzxK4v8/086NSHPSiXguajP/J
	 f7G9f04cmK7KzK8vKStPObYgPxqg5m6Un+LqNcxvtJQQwzK5ffCZeGkNdCkC+2sth0
	 FxhQ5CYWQkk7sDVf84JEDbO0P1sv36iCRQyUn4ra4f+jbIKab8hSJRc2IppiDjKgOw
	 cu5PyyTzy3gvO1ghlutJ7q5B1Iae/o5UtKHDLtbByhG5LSDGijQ+cycG6tNgy7tWq+
	 oJkluUew9txkXo+KWOxAUkNcwv/wo/i0oZj3yRbzAE0e2ppWU/IHBQfz/UVS5Pnycj
	 6+1Y2Tju5ChrQ==
Date: Thu, 10 Dec 2026 09:33:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Mathias Nyman <mathias.nyman@intel.com>, kernel@collabora.com, 
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: usb: mtu3: Add support for MT8189 SoC
Message-ID: <20261210-fine-mutant-stoat-7e0cfe@quoll>
References: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
 <20261203-mt8189-add-usb-support-v2-1-9021c5fe2acc@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203-mt8189-add-usb-support-v2-1-9021c5fe2acc@collabora.com>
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

On Thu, Dec 03, 2026 at 02:37:24PM +0100, Louis-Alexis Eyraud wrote:
> Of the five USB controllers present on the MediaTek MT8189 SoC, only
> one (0) is behind the Mediatek USB3 DRD Controller (MTU3).

Mention the fix for enum, please.

Best regards,
Krzysztof



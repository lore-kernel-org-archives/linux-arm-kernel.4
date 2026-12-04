Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6BB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=euAGickH;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BD4Drcmy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QdlR/V55k9iUbLgW5estuCS+E+OKUBX60q9Xx9naDrw=; b=euAGickH3TT7+ILEeY862wRIvk
	D9g4qWw20ohZJZ/hLe6Jl0pBd1F0HK7zTdb1OL9Ol+diE2TSHYa4m2CgoVeG4vmRbMs/iFJULjJTl
	R7ehC5T5QYV8O6WOFgfpsI47NfB6Bddee135Mhr/9gtwjNtSBo4TtR5siC191DAZsEtYeW0+m1mY+
	f6g90iiz8EjUXyWJWOKfZnuMkMF0QdPPVaKoZ+P7DnSvdLHAt7QoN4eLToRULU2jxLD0UiVokIPpk
	798o+U0jEld/Ydconzb8AIKH2QYZ2h5KuDKPL2IAsJneDqWAtcj8VSXiENTK+ZQWSOl4630by8fpT
	pZYWU47w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBJ-0000000HGhD-01lI;
	Fri, 04 Dec 2026 09:02:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPB1-0000000HGZ8-30cA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:02:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6DB614033E;
	Fri,  4 Dec 2026 09:01:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E289B1F00A02;
	Fri,  4 Dec 2026 09:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796374919;
	bh=QdlR/V55k9iUbLgW5estuCS+E+OKUBX60q9Xx9naDrw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BD4DrcmyUJ9fAcdQNJJFFZuXhX0g4+P6c2ZTrIkYejbWawEanP7w3LViwbQkBwJOJ
	 NQIvf3x3BMeScCq/QFYYeCsx91HzQzJBWtVGTQ6p4HmwkGkhTrZo0ENu2riNDDZ38K
	 OfRZtqqz5AbWEjQ6Z21ut1dE0vmJ+G98bHQV2ppA=
Date: Fri, 4 Dec 2026 17:44:48 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/8] serial: 8250_dw: describe the Allwinner H616 and
 A523 UART configurations
Message-ID: <2026120437-earlobe-pregnant-a99c@gregkh>
References: <20261102-submit-h616-uart-fifo-v1-v6-0-25afcb346b0c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261102-submit-h616-uart-fifo-v1-v6-0-25afcb346b0c@gmail.com>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 02, 2026 at 12:55:15PM -0700, James Hilliard wrote:
> Allwinner UARTs use FIFO-relative receive thresholds and an optional
> register layout that differs from the generic DesignWare integration.
> Describe the H616 and A523 integrations through dedicated compatibles and
> common sunxi setup helpers.

<snip>

Ok, I have _way_ too many patches from you in my review box, and no idea
what is and is not the latest version anymore.

So I'm going to just drop them all.  Can you resend all of your pending
patches that have passed all of the most recent reviews (after gathering
up the acks and reviewed-by from them)?  that way we can all start from
a known-place and go from there.

thanks,

greg k-h


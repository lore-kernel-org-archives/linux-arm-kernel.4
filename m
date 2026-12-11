Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA4B606A329
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ND2cPPWc;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sWMBZvJV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+zoH763PO5+MoBjI4h1Agl+ao8TGotpD0lssy1zm2EA=; b=ND2cPPWc2tFDNA0fhuqLHmsi3U
	wofGxjR3Q6VdTT9GV1uhcWsJwzgPtuOmvJVhfzyI2eUXbM4pqFePLbXgYG9tXKpPuYrkJ/ibLbclR
	7hasunsfYpuSDUGrfXQBc/1golGmMGK5M4YAEXG9inBgbTTPehgj54UyDz7kx0VjFUNVyLQJBgTGJ
	sxc2AFjGLa7Bosp5Dq6U7T/H8ivxLKNvRjF5i69o42kRDXfK3f6iOl7A9JPoZ6+XAuSVN9ek5UIQQ
	VFret9UVbADR7nPa93jDjG2VRGEG4KuLoeb+UJ96Z5l3iD+mQuKX7wSIEUGTnYF9xXlj+0rhLX5/F
	LsdXQCUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2G0-000000016xD-2h9w;
	Fri, 11 Dec 2026 15:10:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Fz-000000016wY-3amE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:09:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 113A5636D1;
	Fri, 11 Dec 2026 15:09:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D9B1F01562;
	Fri, 11 Dec 2026 15:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797001798;
	bh=+zoH763PO5+MoBjI4h1Agl+ao8TGotpD0lssy1zm2EA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=sWMBZvJVbzLHjC5iKH6vqZHYZf7L8CzsPDN5TO4BJQiBZRdzuhwZkTHA7WRdNzATx
	 DP7+gYAl9m6C5D3bDrp/dbOsZ89gAkXBx1R6zghAzBdR0XksiNMwbNRejDEECjObyy
	 9etNqt03FElVLJ1Cu6S486UK9tm0DBh6Q7GbZrN4=
Date: Fri, 11 Dec 2026 16:09:56 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Cc: Marek Vasut <marex@nabladev.com>, linux-usb@vger.kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
	kernel@dh-electronics.com, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v5 2/2] usb: dwc3: dwc3-generic-plat: Add ST STM32MP2
 DWC3 xHCI USB controller glue
Message-ID: <2026121139-rebirth-doze-9b9b@gregkh>
References: <20260910052340.246717-1-marex@nabladev.com>
 <20260910052340.246717-2-marex@nabladev.com>
 <418a8b98-33d0-49d2-9b61-b8ca7ec0204d@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <418a8b98-33d0-49d2-9b61-b8ca7ec0204d@foss.st.com>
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

On Fri, Dec 11, 2026 at 03:57:41PM +0100, Fabrice Gasnier wrote:
> Hi Greg,
> 
> On 9/10/26 07:22, Marek Vasut wrote:
> > The ST STM32MP2 SoC contains one instance of DWC3 USB controller with
> > glue logic wrapper around it controlled by syscon. Extend the generic
> > DWC3 platform driver with ST STM32MP2 glue logic specifics.
> > 
> > Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> > Signed-off-by: Marek Vasut <marex@nabladev.com>
> > ---
> 
> Gentle reminder, I'm not sure if you're expecting some new revision of this patch ?
> 
> The bindings have been picked, but this patch is still pending. I have some other
> patch depending on it.
> 
> Could you pick this one up? (I'm not sure this still applies cleanly)

DOesn't apply cleanly at all anymore, please rebase and resend.

thanks,

greg k-h


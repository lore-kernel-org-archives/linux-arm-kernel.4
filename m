Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CAD606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FbDkMUgG;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ijGEu/jQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rP+6ZJOKcsNC/7bzR/OUWMXlS4edQVD+TcW4soYy948=; b=FbDkMUgGmgp+nBMxguepY1awSg
	JYWbL4Omk74i40FuMV6qWdPN2BWYs+Zi9WNy6LLUJ1zXEX4qrXYM/QiV9HUPkWjTLtblGxgBXyJ5L
	dLUsC7PL5dGFM0oNfNDezCJgcJgFqMTCWVDY/Hnu/m/v5oTIBeScCIvCig9t2SEeNgxuFSZupguU9
	EwiqReylmOBJILfnQoMWHuwbrVn/NOlHEptDoTtHtocvLUWyoAcFJyja8btYcLI/tmFl7wpjIWWIf
	tEiyNjH3Rf7OkWfccdpgTf5fpzXnlGkqvv7U6J5BRwpR4QDFcMz/VPoUxrFIb5XzwS+8M3FwAr+aX
	VAssvlDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1mF-00000006lW6-2PN1;
	Mon, 14 Dec 2026 08:51:23 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1mC-00000006lVg-2Ycc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:51:22 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3268977a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797238277; x=1797843077; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rP+6ZJOKcsNC/7bzR/OUWMXlS4edQVD+TcW4soYy948=;
        b=ijGEu/jQZ53HFAFQS5egVO9iKsXVAVnWZ7VdR7L4wEB/tT/0ggQLtweZXEb3arwnJa
         CaL9DI1RiaEcDIgCZfjYRljwbFwrY2zRfYkh6Ny3MJ/kVha9GK8GN3mPFB3JZC6jq9oX
         h6hQ3DGza55vKpFIJo6MxRsSmSkNPLKWlsNmz3IFPBfP87UhD0RLN4S23zzvUgyMlx/N
         AnK85cyMn63d9V4AmB9mcocrjHrlT/8F0aV1bIyabyd4t6isC++noMsnwHnaNBiKYy5d
         n2q4jA7VGNR6yCTdiMtQ2+PQN2b0U5c4QoijyA4VnZmWAxHfQd67Mf0D3ndbnvmRsfMy
         AnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238277; x=1797843077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rP+6ZJOKcsNC/7bzR/OUWMXlS4edQVD+TcW4soYy948=;
        b=tZrI0UuiRMJ798LYHrhqS9od+FtkSAzmooTP4moHLWSyrejVNfpieO6JA84x1hz54x
         swOOf5LmazzVu3TjukAn5B5hM8cK+en+tlJ9f/RAH6UtwwWAjtoVb/itf4+dedkUWDOB
         w/BT2P0VFyrcNQAqF/GuCII7ZNNPHZDPygMIlKFmTW9YCGDc2lTmbh3paI0vk6OWRtge
         7AcnsFz1q+8Qqg24npfJ12uDKOtsBDzPlr3lKmMpz1TPhozTR7XG+0i0UjJmQqCLJiK0
         f7Td8a6yQjzhCHQkIfRXbQz/SXkI7C06Y4M2zpsHGbAEBzV2dCa9dnQFLOSMod5nKrY2
         nS2g==
X-Forwarded-Encrypted: i=1; AL+hErFmh3yK5ro+y5Qgqta7Y4+mQoyzbmjFMhDXB2f3UNaSlo2856Fh3FXS0/bHY9xafj0EZ//87PTdObe7kdd/S7cq@lists.infradead.org
X-Gm-Message-State: APuU4Z/h38Jx1pSAv0VFue85Mg33Ay+sx2E3ncY2RvFoFvfAEUVdhorf
	Lq6NwMAlg01st22/wAgexVrwrp2Vq4SZH52Dp5YNh38nAr5+/3i7mtYZ4ZEC6wQka9Xj9fcz8iJ
	yd824Vg==
X-Gm-Gg: AZFdTZdHNWilvDS/uZiWLYlT8WhwoyOHaJo0hUniZe1Jid6cZrokIDLj2bL5l8jvIDg
	3ypOzGr//y5y1yYK0saEG/RA0Dwf0ToYuRL8E37K4HK4dI/LTZek+kTRP/KPbcwB1UDx1gTllHK
	MYTIE9XD8q4R/lotvlmw1TR2B66Myprz2RXviVhhTLP4HSr7QWgBcy4OpTVmjr8CiFsbOgaRF8f
	MzZfD2LMNATmhSBgbRFyywvbN6sMyJx/+6H5mUgNR3z8iBtaIR5WssUjU/3XzlGyB6DgCGykQH6
	i/mxq2H+f/uY+YCdK4hstpDplELJPJzYiCgvqmI2kceN+53Oz2bzl62Hz243xmVOqZnNNhH1BHE
	eDzuCqFRD9ioJjkytOFQt3GhFa72KWnUGFBrpI1Q6WkLLJ9P0Q5wTuDKU4Ohvt10AYaFbdFrqsQ
	97HXBX0o0WI/bHVhJH9fITDqFBZmJcrCR5VPBbwjezWJraLjQr0vEUdwxQyJXBhAFwG3UK+BOL5
	+CC2R7z7jA7P63+fQLbtzyqfNbkYs41uR6joW3C5AOqxWzWuu4cWC+5NhHMA94EydrQz59XrhRa
	7H6fGUuIxMYdmyGNT4I4oog1Eo/qwoU5AdkqQ5CqK9EJKuWPjJNdfLNwCdW4EEBy/WoVVuLIkrN
	PAfAHf8zOlw==
X-Received: by 2002:a17:907:9283:b0:c55:8852:5272 with SMTP id a640c23a62f3a-c55f3c1e250mr311127466b.47.1797238276956;
        Mon, 14 Dec 2026 00:51:16 -0800 (PST)
Received: from google.com (202.70.147.34.bc.googleusercontent.com. [34.147.70.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3cdasm156336966b.41.2026.12.14.00.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:51:16 -0800 (PST)
Date: Mon, 14 Dec 2026 09:51:13 +0100
From: =?utf-8?Q?Pierre-Cl=C3=A9ment?= Tosi <ptosi@google.com>
To: Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	Mark Rutland <mark.rutland@arm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Peter Collingbourne <peter@pcc.me.uk>
Subject: Re: [PATCH 1/8] arm64: Clear PSTATE.TCO when enabling user MTE
Message-ID: <ax-tl7QWIEF_1otq@google.com>
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
 <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
 <ax79WYTauqjMj790@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax79WYTauqjMj790@willie-the-truck>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_005120_705188_6F247995 
X-CRM114-Status: UNSURE (   9.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -14.2 (--------------)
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 08:17:29PM +0000, Will Deacon wrote:
> > Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
> 
> Can you link to that review please? I can't find it in my inbox.

Sure, note that I have reworked the commit message as suggested:

  https://lore.kernel.org/linux-arm-kernel/avNjcKtuQkZW0_Sr@arm.com

-- 
Pierre


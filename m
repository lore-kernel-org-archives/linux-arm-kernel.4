Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83712606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=InRk+keL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yme/PncN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=; b=InRk+keLcRJh9u
	zONnoOSQk3PIx4Vesr5PtfunL4aryzI5FhGBV184Fqv2AbJE7SQfanXxh0RTENnuPGsGViCyIt3aD
	iK4BzVHENsnl+cw0LwvvUSWEDSi+39AaBhw13cRFLx4eBZFyb6P8Ef/O/9eAJfqEkAw/qzKurk3os
	S8UbxcCUlJubDyO6+ox3n0vHP4evoJW5/oQIlfGOVkN1Vv6utetL72uqfmsm6FYrxaMBoMcSLKby1
	GRAEiV5lJ5lb715MPtKZ8M3wP+gGFpuFKje9BIibEeQMzre8cV2PQf/8AvEJT1RPlZeu9FK5ByDMX
	a7S1/X2yRlF0YVLFbDNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTON-00000001cmt-1ppc;
	Fri, 18 Dec 2026 08:32:43 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTOC-00000001cij-47wz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:32:39 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so9843285e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582751; x=1798187551; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=Yme/PncNYi+oimBYg7xm/T4hHI/7LKgY1TZN+y1GHILRSnZOKuVtY+HDCRcwm/66n6
         OSD3+7X10SUifS3JPB+bNNJPPZLDqYCYkfrugpMp4615BLs4jmPCPtC3bLIUt9NbFd5a
         z2IaElq2yRTbR9qmDO8pG5f6sUQHEyInpSQNFHAuxLax6258wLZat18aXA1pRh4DeV4q
         yDM9qiCR2+6D6iR6jnCRnUb6Mw8BaX4kIVnrHumOcnDiVEcryfcOJpw6wBxjLVoOKYk1
         /vfGfEc3BxzQoqRM51JuQLt1fXd2CD/fX/WMQ49h2NHR8w4Otc90l5qY3tesAH39aBjv
         WyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582751; x=1798187551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=RQyhEw2hEUEAQxfqc5Ysgj78x838hTkibHs0bTQIFg3TfANHuN7NRzSpUOWzk+Iu3G
         xEB39ByctqSRPh4JyG6+QuSVWn34kMDMrZU6s7f+AQDEkfKOZqB9MRoVneZPhtFB+O3W
         dgWNSgXlctzOoG7xlxpJ3uX4fYJrCy/37+bKZwSZIJcoVRvmmtFqTf942tEKrIeq9tv3
         z6ZqDN1zsBdypJbOodVcK4NJ3WbKtFOsvvC5bIA9EMZQMmL17+3hjYYK99lqIQG/Ce83
         iqkaE8Px/qpSTeuIzFv90vaTStQDcxsNa31crYdltvHWMbZTkwRlYgIr4GybbxD7eSJ6
         q/MQ==
X-Forwarded-Encrypted: i=1; AL+hErHw/8kXkrtZV4wRvUOd4eb76TN5oB16fQ2QC/zunVDnakjO9uRoIHSxXbjeJyKG7BcVoesbGInv6CHo9AKfd+X9@lists.infradead.org
X-Gm-Message-State: AB4q+uEAyPPXtqJXoiS5ANNJ2XRyMPnDDwOO99WjZXrocWx+Hs7CFmyY
	esZcLQIQSjWHHPo1VBH6LkomBFh47kizkIbxoYjnF4ON15wmthPnWmPw
X-Gm-Gg: AZFdTZcmyC4P9W2dTKcoUtPuJrJw5xhMCpGA4r7KjeMs70l4nD8Jllw+yGGwynDcng7
	2yrr1iiAKv8QesTsxaXvg8koXYQ6iWLOAycyEogJfg3pcqPLk8qdAcHWfG5bmP4lbYa3S8/lAMq
	uQv6DGNlco0JG5h5UU1vmhMYxw+zpawuRSameHCLMuithM43js9+vkErEfHS7gF85fpEmu4WrTT
	67oT0HZLB5AV5Baw2hYBI1kPe3FNFvnotcSUs/hD2uJhU7GZYb4VH+4AAGYKiXXWyNSA6tXo883
	i1Bmenu8q5+5JmMfMJXOC65MVJWEBc/XsqNhV/PXQrluExY04FbT2OrnQ72z6qIkN6SW+EdrID4
	f8sdcpEFf2dUvu4xdQJQlno44mBIp4CXEejn2neEgLCeVlHIcHgrLbMAgflnq5MqVTXa+he5FGc
	exEDM1Xw5aox7fyiN/aJ0utds33Q0uq94R/dAIux6SJAt4xC5BiJjNOzJc/zjXsTVoQ+nMESmTn
	UrX7iRGcnjVFZYx0NZKvX8+zKlPfqBidprrMIwq4lL6IMHkGl3KvC+rHP660zbMGvh0OYxQ8kQO
	v9Eg9qQjSe/2fVpzxWfuXrUhbGkq6YoODNc9wj14x3Oo12E4mVHR0k2F/zU89qm9RCXjN0d4
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr18375125e9.26.1797582750933;
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm31147615e9.1.2026.12.18.00.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:28 +0100
Message-ID: <20261218083228.1748816-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com> <20261217100130.2445917-4-angelo.compagnucci@gmail.com> <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_003237_052554_05FAD1A4 
X-CRM114-Status: UNSURE (   8.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 14:57, Krzysztof Kozlowski wrote:
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.

I sent this patch again alone, as v3, for the sunxi tree:
https://lore.kernel.org/r/20261218083213.1748415-1-angelo.compagnucci@gmail.com

Patches 1 and 2 are replaced by James Hilliard's v15, now in
tty-testing:
1a0defaa83220 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1")
031a3d6de3fb2 ("serial: 8250_dw: configure the Allwinner D1 UARTs")

So this series can be dropped.


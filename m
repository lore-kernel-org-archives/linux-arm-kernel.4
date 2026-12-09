Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD1B606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hKqS3sW9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdY83edL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7otzRCoNKdrnB+HC1OyNLvtf5l/KdD5RHQXeb1fcwts=; b=hKqS3sW9vxKav4
	OfmUd4Jaon2vrEv+1yMszimJkCqLi3YJCqaqzCo7iKn0reqXTEIb16GYEouvEHfvOZeOZw0cUSiM/
	ROaVm+S+soF2adfdf+3+P9UbwI5qtZ5uAxsYtOpT5Rh9OYq6bCgWHDmqFP8UDNBW4VkPaaOzfRAjt
	oqWGuKkOdiEk+fgejxywRdO9SDu7dRP1po+CUv7eIopX8URLZxtMThKsbnsqEpEGSZ6f+9fFZQcrf
	6Uu3PQqOL7kW87tp2wd+2NWSuvWK5NBeF++QRX43mE7Zi9QuVaznDY1wIdWcaXz9QZh8GSvExEvYc
	1NXr5ubST4OLIQAxq90g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJTP-0000000CPqa-2MsA;
	Wed, 09 Dec 2026 15:20:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJTO-0000000CPqT-3VhU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:20:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E664162514;
	Wed,  9 Dec 2026 15:20:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B3741F0092B;
	Wed,  9 Dec 2026 15:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829649;
	bh=7otzRCoNKdrnB+HC1OyNLvtf5l/KdD5RHQXeb1fcwts=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IdY83edLCnw41XOihsNoK5F508qGDF1SCA5eNCjbarG+RDx8vqC0DtWz8c83FGI4P
	 iXlwDBIVY92vpvrwctJ/xDqWqYufP8QapjD4OsPaQWLz1hFjk1aSd0e/y1CyLG53xL
	 90032C7kjY4IPxDgzVTXnhzLakI6R8p+glJRcBOBMgqN6i+k1JYO2riHviq5rIqRGI
	 MbY5JYc9TXOSX2awuUSvrkRmxDfypRUAXvCCCmzKvC01mIH8PDJXd2SEgDWhrUqhiO
	 DHFT3s09pOGLiOpl1MmZtTWHEq+/sWM1+0rYfppXRfzErdmZH92nNZCPJ2aigNVHJV
	 +dJHfq1pOICSA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 Hongyan Xu <getshell@seu.edu.cn>
Cc: Marc Zyngier <maz@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=E9=91=B9=E5=8D=BBki?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <179474326811.103840.15695658964160156282@seu.edu.cn>
References: <179474326811.103840.15695658964160156282@seu.edu.cn>
Subject: Re: [PATCH v2] PCI: apple: Prevent module unloading without IRQ
 teardown
Message-Id: <179682964573.650866.18009482246295701519.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:50:45 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 15 Nov 2026 19:47:48 +0800, Hongyan Xu wrote:
> The driver suppresses userspace bind attributes but still registers
> a module exit callback. Unloading it leaves the PCI hierarchy and
> unmanaged IRQ domains and handlers referring to released resources
> and unloaded driver code. Removing only the root bus does not make
> the remaining IRQ state safe.
> 
> Register the driver without an exit callback so a normally loaded
> module cannot be unloaded. This follows the maintainer's suggested
> first step while complete controller removal remains unsupported.
> Keep the tristate option, so loading the driver as a module remains
> possible. This change addresses module unload, not dynamic removal
> of the platform device or existing probe-error cleanup.
> 
> [...]

Applied, thanks!

[1/1] PCI: apple: Prevent module unloading without IRQ teardown
      (no commit info)

Best regards,
-- 
மணிவண்ணன் சதாசிவம்




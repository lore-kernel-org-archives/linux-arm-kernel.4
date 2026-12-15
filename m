Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC2F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 04:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xntnhYEL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE385nBz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kCeCjKJR6IgSku49uqkY+S2WMK4tq+XzDIpUUIvvcoo=; b=xntnhYELDjZVM0f482hLe91GFN
	NjmEYLd7imw/cXuw8H1QMZ9wgiN3mo1DrgjccVJ26SWFXNRR4Lkg6YrZ+9JMI9MjFf9RJKuwv/BWA
	poPKlALQngve7JtleAMhF9lkGoTENbsgmd5zo8+oMIxFCN+R8dRo00UXtMlWbSq6+RNswpZOXWlcE
	A3YKqgkCkbupHWE3G+QhbSqVPDoDG6wmAZ8z0MLmYpdi7Idqg4TGmCO3W9ZB8ehl5EoVpt7nnMs7B
	TenAFBzVYnU7UxR34IjVf3BubrLIFVLQ2Iecjx5Pw/IYwd08iDXOYZA6m8hJICefyseyuoAQ3L9Ea
	jPr57zeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKWa-00000009cDY-1SZx;
	Tue, 15 Dec 2026 04:52:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKWZ-00000009cDQ-0RUp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 04:52:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49E63611C4;
	Tue, 15 Dec 2026 04:52:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E069C1F01564;
	Tue, 15 Dec 2026 04:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310346;
	bh=kCeCjKJR6IgSku49uqkY+S2WMK4tq+XzDIpUUIvvcoo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nE385nBz7/W2O9DwjDyAo9dN7SNwe2YmPQMHuecIQA2oGdD7X3m6XaAjYYZdrmApS
	 KOQpkEYnCvIoX4s4ruS7PFKCQ1Y8NhgwG9uY2msfJSo7rbIMl6zCMz2BrCYXLHdmZe
	 fi6UuMKOAjuCmFLjwyk2Oh88ZHAL/mVeNeTpDXdQkoOAoCpgGaW/S4BTRLOW5Rei1x
	 y42UZyzvp3L9YnjtuQnF/uK/QxgyOU3sFh0DCuRC3MYvirFvmv+8k5WTcCsGnH3JdE
	 rBnRvfobgcRxOwqF+PgyI6i4K+3AlwzCZwU0E6HoTkpKjYh/yHxtT8oz4+Wlny8+Mi
	 SfI5NWX34OLmg==
Date: Tue, 15 Dec 2026 05:52:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yin Li <yin.li@oss.qualcomm.com>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Ben Horgan <ben.horgan@arm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Jonathan Cameron <jic23@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>, Johan Hovold <johan@kernel.org>, 
	Conor Dooley <conor@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Drew Fustini <fustini@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
	trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com, 
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>, Huang Yiwei <huang.yiwei@oss.qualcomm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
Message-ID: <20261215-petite-garrulous-capybara-bc37c1@quoll>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:55:33PM +0800, Yin Li wrote:
> +  msc@0:
> +    $ref: /schemas/arm/arm,mpam-msc.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - ranges
> +  - "#address-cells"
> +  - "#size-cells"
> +  - cache-level
> +  - cache-unified
> +  - msc@0
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    cache@19870000 {
> +        compatible = "qcom,nord-l2-cache", "cache";
> +        reg = <0x19870000 0x2000>;
> +        ranges = <0x0 0x19870000 0x2000>;
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +        cache-level = <2>;
> +        cache-unified;
> +        cache-size = <0xc00000>;
> +
> +        msc@0 {
> +            compatible = "arm,mpam-msc";
> +            reg = <0x0 0x2000>;

So the same address space as parent meaning it is not a separate device.

No need for child node at all.

Best regards,
Krzysztof



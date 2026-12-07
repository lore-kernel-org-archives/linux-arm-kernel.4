Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29139606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 05:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MY86a7YK;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=YuPBOaTD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NNI7zkmsbdRB8Xl9l6AbTLAUr2g1NAGlw8xcVm3RbdM=; b=MY86a7YKm7kMLK
	avjnRbZNI9Xspe7vreI2eYOeL86q7GJms2sh5evyMw+pvxUCRf/360hYjbNzMQ0yeo5KNyJVFWMtM
	zAacjQPdbMMyVAcI0I/Z+AUDVHtE1fsNGV+Lgn5xR5ihOoSqScFoNpTkosUAI9nj4SHZstfHtUGJi
	hgTgWD4qCt5lzedT/QOW87ALx1kZSKdoNV93eCoqgodKE6serOHfEspfSqE9ooNr4HBgPGzX/Z1L8
	VUfmLgm7Yy6LKqOwfeZTIyASxxNpnSOabm/WjOqSyFhmqne4+Onk55Stu3bDSHSHkUyG2EDGqVBA7
	XanjG2zROVDWaBxlz+uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaR0e-00000004e0R-2Vqg;
	Mon, 07 Dec 2026 05:11:32 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaR0V-00000004dzc-0bwC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 05:11:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796620277;
	bh=NNI7zkmsbdRB8Xl9l6AbTLAUr2g1NAGlw8xcVm3RbdM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YuPBOaTD7Yi8jc22b7D+QKV1yFEfZzRq/EFq7HRtrO4lTPJfIAssnf/28GjxWt0DC
	 EJBnyEhxnTR+oBIbuGl7x4kd+IbfL8h4HtPrLVwD/yB3qgkf0N6PKIZV15wRsWeCv9
	 8SaX/YXhOALvglAb3VBAicFuBMK0TYbgC20lupDCnDmuV1VXOWWOMKbBbZpqWbG3b9
	 WbzuLtrWMY2BSBIGU2MEhzxBue3kZpl5Y9SrcKeBzsih1JMyYKYd3vRKuXRCGEvweV
	 z9oJityWjqcNUOrctoENAEO0hoqpDW6AkjCRu/Hwd8+pcLBOfMQJjmWFPHvpC2Qoqr
	 huYZWOTDUWnrg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id DFAF3611FA;
	Mon,  7 Dec 2026 13:11:15 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Carl Lee <carl.lee@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 colin.huang2@amd.com
In-Reply-To: <20261118-arm-dts-aspeed-anacapa-remove-unused-eeprom-v2-1-ba49ad6e1e25@amd.com>
References: <20261118-arm-dts-aspeed-anacapa-remove-unused-eeprom-v2-1-ba49ad6e1e25@amd.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: anacapa: remove unused EEPROM
Message-Id: <179662027489.3218992.7393155729840827312.b4-ty@b4>
Date: Mon, 07 Dec 2026 15:41:14 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_211127_057397_695869C0 
X-CRM114-Status: UNSURE (   8.17  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 18 Nov 2026 14:47:53 +0800, Carl Lee wrote:
> The HPM board ID FRU EEPROM is shared between the BMC and host, but
> is not used by the BMC. Remove it from the BMC device tree to avoid
> unnecessary BMC access to the EEPROM.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>



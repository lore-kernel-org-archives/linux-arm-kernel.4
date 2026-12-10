Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA41D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gd/zTZMW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Czf4/efA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:Message-Id:
	References:In-Reply-To:To:Cc:From:MIME-Version:Content-Transfer-Encoding:
	Content-Type:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OXIUOCtIahwPejQ7Vp9FVR0Uk8wAT3Qs7w1JWikUEDM=; b=Gd/zTZMWxAWgv/GEfJmy+4Zimg
	HSr86vINLfN75ivrQy22URMwSL/1NfUfx1+IHUwwwz9KKYB1ENGUwYI3J297RU6j3Xlr1NPFWnhl4
	J3TkhnaY8cKx/Y0GSixJpPlkQPbQL9qeXK4JjtadKrKgfP3rIm/RQh/mcTL5Nda22AgXp+DaSYmr2
	Z+rrqYugHfhhgTNAKjSAcpL/DraW3gJ9fz2riFe6HEZPUMuuq2usKTJs/7D34XqKRL2Kkyd06GH2O
	5JwxcWJK0aDf+uTYKkpRhtZ9UPAMdGhk+2roLPaLnUy3lJKZc10Lc64X9nGKCmF836xnhtd4xKM3G
	gQVXtf0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf0T-0000000FSLr-3QUc;
	Thu, 10 Dec 2026 14:20:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf0S-0000000FSLU-0Phz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:20:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 652DB4582F;
	Thu, 10 Dec 2026 14:20:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1390F1F00A07;
	Thu, 10 Dec 2026 14:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912423;
	bh=OXIUOCtIahwPejQ7Vp9FVR0Uk8wAT3Qs7w1JWikUEDM=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=Czf4/efABiIN9DAhJWotJWg2d2u3GzX2jFKv1k+YzuWAMsLRaH4fylU2zyDGjkst6
	 TV7P/gizcTOg4t9U/cPHV4jaIzeYEqb1jK2cD78zNLPbNfoUWW8spJD/sL90SWkn9c
	 abPA3TjpfOQ4Hdtnhk3MNZDhfNwdgAELAKCrslc7IzTV2RMvhqI4FZvUqnoWECjBIp
	 sFKQJmVMh/WdGSCRTsADXxmkJdHKY8um7vClUdDNEphO4qNUs3RXFsov+0lf9ckPDU
	 DGVnrRzqB63Cv0BiKV/+sBGQWP2zI1HSgHEzA9iN8BAw55Yx4eZegbCH9vVmz3AwQg
	 DInTodyGb9GPg==
Date: Thu, 10 Dec 2026 08:20:22 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: linux-kernel@vger.kernel.org, Daniel Palmer <daniel@thingy.jp>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Romain Perier <romain.perier@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>
To: Emfox Zhou <emfox@debian.org>
In-Reply-To: <20261210085155.7-2-emfox@debian.org>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-2-emfox@debian.org>
Message-Id: <179691238851.3053546.2139369289143895920.robh@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: add the MStar M7642
 watchdog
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


On Thu, 10 Dec 2026 16:51:54 +0800, Emfox Zhou wrote:
> The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC runs off
> the 12 MHz crystal; the timeout is a 32-bit tick count split across two
> 16-bit registers and the current count cannot be read back.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../bindings/watchdog/mstar,m7642-wdt.yaml    | 38 +++++++++++++++++++
>  MAINTAINERS                                   |  1 +
>  2 files changed, 39 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.example.dtb: watchdog@1f006000 (mstar,m7642-wdt): reg: [[0,520118272],[0,64]] has more than 1 item
	from schema $id: http://devicetree.org/schemas/watchdog/mstar,m7642-wdt.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261210085155.7-2-emfox@debian.org

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.



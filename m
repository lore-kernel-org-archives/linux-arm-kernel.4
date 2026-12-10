Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E78606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1P1Kcg/0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=anxD6WJ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=; b=1P1Kcg/0bVuhEP9PoS4ZmkvkBc
	u/FnxH09ucBzPpQh+kMt9qCVnjJ0sX3UnZ0qPeLGI9McYgt1ygw7+YYvHCuR8QpOkOheW+lqoloR5
	CVjoXNIJwhsNbqI3o9rBliWJsA17dz8aXAkhT6fM0FNhA1pkDeaFpraqepJaz2KEYO3rXwCRYary0
	+ehEbcHvgjuq7nCa0EErwQpPmdILqSnl5Gofst691QjTUFQwrMRIkziSke2hbvimAJlQLXbISow6w
	+cZbVQwAYQp0RJkogMs0bXA3hlhxPm5te+FdiSG9o4/T+avjrTVLO1tPR90gkPRBku28C1nm250dt
	EN8Jq6SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfZc-0000000FcEZ-081I;
	Thu, 10 Dec 2026 14:56:44 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfZZ-0000000FcDk-1Umw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:56:43 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so22426545e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914598; x=1797519398; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
        b=anxD6WJ7HOwu9yDeBUqq9kRzzc+Edh6a34LJPxDe69po2GK50VmjAoCcpi8p/4FXg8
         2T3tIdH4KDkj23jZ9FKZ9JNaN+2Aokem3rSj7JDAE/L4jiIK1sZt7HtANICwctJ9OklV
         tvpuyxa2KuHVwGzDwip0QuBbx4Ft0urSztTNn4UPCBKcNFmDhd3rJx5CGG4fMAdu9HQf
         cksR8NG+Gx2eeTnhQKzbdkZszZevOWqEdA/UA2DrJEScJ0vRGfg/N4FmhpOkKcG+wxsJ
         3XARQpb/YRHTCxmjghnOdspyPsBBDUd9XapOXrp7AKtgBvwGEA4yRUIX35QvcWLXeuSx
         D2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914598; x=1797519398;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
        b=XxHIoKw9ISCAvBFfHo4CSXT2v8rG9D8OGnRUbjulSyMp7xnV2b/gp7GO2c4OdVOWut
         /zgOm0BQE5RcPscj11EdadyIf5fds8zE4K8XIMTxGBtmvbgIoiYnREFOif7Ef4jnB+Nz
         6+6BFS1HhsESvYvmfta6bw8bjWUMR8ZfTaZkz4Ywe8e5CadGyUL8QbsufY6RZR2DQx+C
         gKgC4J6SAsQMk8pKTpIcVrGxQsmICILOe1l6+jsVbLZchdao++4WBXN33/AnGTxamLP0
         xHRb0YLvMJorKnMnDLhxaxW/EaE/rP0AGNJ3mPuMeZYycZ0EljHqT3ZXChceIYEplhdA
         TDMw==
X-Gm-Message-State: APuU4Z9urwG7FtLODfNWDHS/7/n/O8oIPq3HyZZoxxCuFJUlpkGwG8td
	IU5bI/Bprrx+Gq1L7Q50aWgXXuxslknZ283a3dG47K2eeOV8HDs7LoalCwaFtpSQ5Bo=
X-Gm-Gg: AZFdTZeeweqMG4lp0KUxFkQhLUdJx2EIAmX7Dbdm6merHWADsu92ZoGr87L3c5yEtvL
	nQWdoJDo6az90e/U4AW4JE3HQgEkAg1lHCJvOBRUDGx+jc2X2d1pP6te/5juxrDGqC9Xlb4HvjI
	tMWRQ7r65zvpO/Z/5U9wpO2Sfj3rFD67vsfHjz2GSVXD/JzACl022yOgQigr3Ex73pi8G6Vms9u
	ihiWBRCIRcQy2eezQkkfoRflHVAXSTy+1UFX3SigaOBcujQKGIugBiQKWsX6SMcY2S9Liw4O0Do
	F+2UqxtfdIAwVEHRbq0AkzDaC04EgfbNSIO1QiZ6lFu0EgTkMcNYaj2lGjtr1UXViWTgjrezeHH
	otmNGRdv10y1Rhzxk2BDkvowHBLrLBvQrKgKn7NYTkPa6N6bDnOUaPAbzAADeJiQ5xaznNYkM9Z
	G+9exBqbQwWnjaphH7a8Ry84Q5wwZ3ZMp2AdrFzu+yAC2gBPVe2n4vqP9G7Z6tcXI1wgOBXVnAj
	dSnxsa/p/rbGSgyJ+ZW7+LHKEkK7ysq0q6w7LSq3jm/7G+ooWET21SWBLlch3UH/tKRC6aF8jkX
	JcENQo7GmIiXrDFa0ZkHBa/C3FBTAM6WRFOrbzzLovu/Spc7ssDggXE+HmzurAvYLN1K4uOnkNV
	TjNrfqgzxRgGwMQsIxJiX7z4IIu6Dh2QP2LxYN6rt+mreTmvZxkJTfrkk4A==
X-Received: by 2002:a05:600c:8119:b0:4bc:254f:5e1a with SMTP id 5b1f17b1804b1-4bc254f604dmr9136265e9.17.1796914598367;
        Thu, 10 Dec 2026 06:56:38 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e30csm73291825e9.13.2026.12.10.06.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:37 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:36 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] Describe the Amlogic S7 clock controllers
Message-ID: <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
References: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065641_419222_E7721C45 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 10:20:44 +0100, Carlo Caione wrote:
> The S7 clocks come from the firmware, over SCMI, and from the PLL and
> peripherals clock controllers. Add the SCMI node and the two clock
> controllers to the S7 device tree.
> 
> This series depends on the S7 clock controllers series [1], which adds
> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
> 
> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

Hey Neil,
I'm going to push a V2 of this series because I need to fix something
that just came up while working on a platform derived from S7. So feel
free to skip this V1 and just go straight to V2 (submitting that right
away).

Cheers,

--
Carlo Caione
 


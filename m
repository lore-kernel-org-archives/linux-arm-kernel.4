Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F80606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nt7fOYf6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3MylhmO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=; b=nt7fOYf6zFW9S5
	iL2+ApVtaW6SXOxacASbvoJPzYmFvBva/W8g1K7PkP5wZBE0o9hPuGKLaU6OuC+DlWFRgmY/CZMDY
	Na60LbNIER6ie0BbmVw2WLNZLj+U/H6ezT5h7/cZi9QnjyVnmff1c8Su6TNxexKA+di5MpBedoKCX
	lQx5X0NG90MN7XMhia69VBItc7dI833KSouYlQ4akaHtiTDGiZ2BnTSkCGddTiF0WFMFftKNXPZpt
	VR1gHXrgBy/nyXYWwySKNL+a5oOvesuB4ynxHhdNWrUAxhFkxZQ9c5XYW5GKuTbD0ZDcagpdzL6CK
	Z+dJDt8rMWOHyjfX5TWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagRK-00000007UrL-2Zpa;
	Mon, 07 Dec 2026 21:40:06 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagRI-00000007Upa-342N
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:40:06 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8443581eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679603; x=1797284403; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=E3MylhmOQWT45dWulPFSg3Jzjx01VWDPZ4qFxBZgud7+Fiwm4vtDFmvo7ObN4Gi0x2
         C/5RMRGPqmwddnYQJe5BWARx04aJqC9KWqSsVz/WCQydpCix+5+94i1nJjZqyOblJwrs
         dQg9L0NJPkRdI4Bz7ejLhVXSa8rLdN7P+3B0Q8vfUPriMsJ5oYdQ+5eqesStMc0JsMvD
         icnNEWBT0MYuG3wEH4RqHzM3Oe0wYtr3UsN2etN9B7RWYap/cRAcJM0HVE/oc8HRhe/f
         wbvRFsje/o4yLMNSh5hTJxzi7Alg0gxnGUsj89CTwg4nSrzUuakJXBwQWEPXSGo61tfT
         Z8ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679603; x=1797284403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=23eh7PQK+GtgdqnWhkVOC77bbdPm0Ihr0YGWyt3zfQNXZxuqdoRlPvwdJqFoQhADN4
         HGpWlJDDy9Q9WF59t7LhB4zJ4oRIc/r9Fbgmg+vI2LGeEgutjKI1deFrfH2i3ODNEAUn
         gW+V6uXNt5LA05BgIDQW/kbf433GuYwaM4/X0zjPjtI+f9j4aoEPEIWTE31px90g1hrH
         PyrZDHVArUJXcClhYvAvu4tjDJlAY2tvgkxXEBt8//rsGD0HX6H4OlibCbVhLM6wCeig
         /v6cTySUH193NGw2Cq2QlfWFAhg501ATxnzNAWUs63xogRtfcFubAlOGviewcx1NUDoA
         YTGQ==
X-Forwarded-Encrypted: i=1; AL+hErGGn0qezyUaynDEylaWZyb2aeQyawrxMfvK4kr/bdSJlYT6EpqlkbQO2ITg84nUlhrqrwPdA3miFB+p87oNl6h5@lists.infradead.org
X-Gm-Message-State: AB4q+uFILB5BNVh0/TNTyIwgnLkF+lX6hMYpfCg9NabXTEEm2ptHWh8O
	yByYxLl5dTcLP97XOPydZSyGJ6HETo+laKrwApjWC7I0W6flHAOj5q1h
X-Gm-Gg: AZFdTZezC+KAcIAcC39f9jyEwlElLhBee+WDfIvZ+vn3VruBhicruwu1JWng+wbkfCk
	IXHLz/rhQ1yV7fphrtGSQ8E1zKd9czLJPoaBvlB7XPTnb+luWHQ4rMCP6iNByxqjNmWBcFBn79d
	ENrx6plvcLRWZAEyuO04F9X9lOQVzQIY/1Sx7nozB9Pz/FBze+CpLH/o3ZdIZmgIJUvBL2b+RHe
	mN4pbMU6o1EZdB73Af1vFkGqNd/udxk/SnkraRh9XcT+trtU/DnrbPvTiaExkF0k2pZcyF/hVEe
	tt5P3jBoKsUj9UxLU0YoNMnSBq+AtlJYr2mIiRilGUKRk92CV1JtUZShUWclgwq7B5JfXDRESCg
	LauIUT+kk9itowNSmwPsSZNnO3VmJMangYJ6fWs3Ahnyfh7NWR1FCWrkbA2kJSqJvOFpZVlrdGt
	dGZC1ditNbLkOfcY0jxqzRUp78ocTQr9HOcubtaLxVCCmUjQ0CFPOJLfwd422yJAWxHp2Zx4bkS
	hEXlqewyGW1KMV2PZCUKQB/ob0vUiGjb/UovF3HzvD5wyyPAYqupf5UUGcccQGpTLZ5NxrQ9n/p
	schggalOXAMRtShKXnvS5jxNSMg8/LQl+wsKvZZFjG9TL5o33n3SJ7DOAG0FU/Xgi9XW+GvBw/w
	XjvX9qzwq0RSbMO48/EhM7eBOcs+T88i7FASVEJQbGpkSV6Sh
X-Received: by 2002:a05:7301:907:b0:369:f291:49da with SMTP id 5a478bee46e88-3875219bfc0mr12341689eec.40.1796679603141;
        Mon, 07 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:5d80:1c2b:a0eb:d0c1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm52743596eec.21.2026.12.07.13.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:40:02 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon,  7 Dec 2026 18:39:32 -0300
Message-ID: <20261207213934.315664-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207203810.GA3287559-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org> <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com> <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org> <20261207203810.GA3287559-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134004_770939_E6B3B959 
X-CRM114-Status: GOOD (  13.19  )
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

Hi Rob,

On Mon, Dec 7, 2026 at 02:38:10PM -0600, Rob Herring wrote:
> No, Vinicius' series should be fixed. We don't want incomplete bindings
> nor patches that don't apply because of dependencies.

Agreed. I have a revised binding that keeps the D1 fallback and
requires CLK_BUS_OTG ("bus") for the A733. It applies on linux-phy
next without the DTSI patches.

> Or maybe this is another case of needing a bus/interconnect driver to
> manage bus clocks?

USB1 doesn't access the PHY0 control registers behind that gate, and
works with the gate disabled on Alastair's OrangePi 4 Pro. PHY0 does
need it for ISCR and PHYCTL, as Alastair measured. On D1 and A523 MUSB
holds the OTG bus clock, while my revised A733 driver enables it for
PHY0 from phy_init to phy_exit. I haven't found a need for a separate
bus driver here.

The binding checks and the driver build pass. I haven't tested the
revised driver on hardware yet.

I'll coordinate the DTSI change with Alastair before reposting.

Thanks,
Vinicius


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368DC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 01:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m2SaGjdY;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AHLS7UCZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iFoeGz2BIxgb0j4VzXixOvlH/oL2ivFgeQN8EP0UIOk=; b=m2SaGjdYVAYu6p
	eA1xF9xXuVsg+itMydeEkSOBMlxg2IH7PfUu7JTVftTxI28tp0uJSrr4NXag6xNzti+dv4wLIM0B4
	0JkT9t0SsmckZMtHqFvSMww9zDpp2O1Huey0q3+Wy3wRWoQImom5hXf7pZRW9aK6Ex7UqSz77llEn
	yvHDPCMlh5FjhloiEGdMzlnP/YfWgvRwuONk+XNrKDVhjNaPS5FSLV4rdDfPSgifohQKf0pTyQei/
	3JJtbtvrqGCR92Jo9FhduBxw4hYpU1/mrERLng6zxjWwHl9ggRTFEk1O7EaCtGpikIc+5DtEIkJMy
	mpzdHbybWqHCg/oj69Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIQs-0000000GMjP-12Yf;
	Fri, 04 Dec 2026 01:49:57 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIQo-0000000GMir-44jf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 01:49:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796348988;
	bh=iFoeGz2BIxgb0j4VzXixOvlH/oL2ivFgeQN8EP0UIOk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AHLS7UCZI40r4docZuwTQp5zjbY9Hz/xJQ+GzbarYpDW2HO3t9c4g9zMJVRI/XiqY
	 OLEOmf6ZsIk97jyLhOg9jbJGW4+ffPNjVxLg0scjsTUmIy3CORYf6vkv9Mj7XcsT4i
	 lM3Yx+Rbl3V/leUkkO3u3Lu0WZctYEcrgyml5hpbFsln/PyeMLQwLfKLt3dToP700M
	 +Mq+W5FTis5a4fBjmo05axmvbchf3D7MYWQgRUF+EqZscYrzg7ZWLMi1vGEqNhSGKq
	 rG4+5L3NO2C08T/HNuy5W/8QlvWE9rH2BVdYgw+rAbFIKaP+PsvJMHUXcB4bOZLV2k
	 HKHeRm7KA+G6A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 2598D60284;
	Fri,  4 Dec 2026 09:49:47 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Tomer Maimon <tmaimon77@gmail.com>, 
 Arnd Bergmann <arnd@arndb.de>, 
 "William A. Kennington III" <william@wkennington.com>
Cc: Iwona Winiarska <iwona.winiarska@intel.com>, devicetree@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261128025219.2679805-1-william@wkennington.com>
References: <20261128025219.2679805-1-william@wkennington.com>
Subject: Re: [PATCH 0/2] ARM: dts: nuvoton: npcm7xx: Fix PECI reg offset
 and wire watchdog sysgcr
Message-Id: <179634898703.1989206.17045475804096717927.b4-ty@b4>
Date: Fri, 04 Dec 2026 12:19:47 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_174951_297065_6EB98694 
X-CRM114-Status: UNSURE (   7.75  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 02:52:17 +0000, William A. Kennington III wrote:
> Two fixes for nuvoton-common-npcm7xx.dtsi found while bringing up Linux
> 7.3 on an NPCM730 BMC:
> 
> 1. The peci node under /ahb/apb uses an absolute address (0xf0100000)
>    instead of an APB-relative offset (0x100000), failing address
>    translation and causing peci-npcm to fail probe with -EINVAL.
> 2. watchdog0..2 omit nuvoton,sysgcr = <&gcr>, causing npcm_wdt to warn
>    that reset status is not supported since commit 7762911c0d8c.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>



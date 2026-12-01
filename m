Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2CA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zEixQX8v;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H3sfsBj2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=; b=zEixQX8vn5GsiESRBLHdKpD47K
	k56bnaSxUWkaLP7y7qI66VwyrN/OzA3W2Wb5Aj0oQGfKlEJbTws2u0+ETJL+jCeYdk4L0Z3KoDy3U
	dsWhk0ihbfZ/mQWPd+GR/WUdHk8sO9N3XeBtVSMwHY1/3vP+2fLxa+Bynjbh/OANu7PwwA1Ag2n88
	etz82kO4Y0gCEBSnM3jSoQXSAwLaqccQ4yXmEvKC3iu86smmzPX2Cr8cI+EF3RUjRq9XZVa0tPin2
	CI/VY9BX76csUOan0jkoNQqvljGMH7vTMI8z/Bwv7ellHa6gGB0pIf48bhGwPCvdBNteQK62Q39zr
	YzblkyVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJF2-000000070jf-0xLn;
	Tue, 01 Dec 2026 08:29:36 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJEx-000000070im-2Nqn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:29:34 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso6859833a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796113770; x=1796718570; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=;
        b=H3sfsBj2r4c6eJl7f5Xpr3cfbb+yraTje09X6L1j7SHNc/G2UbtaJzKljUouhrBZ+f
         GD59R0b9CUeHORJhtmRvOBnJBoCQoPh36qpOq7IYHntI+3edtFmNlGFc8GlYM7ZnPgXI
         CPaWTRLly4yHcUDJWNA+IcZBIVymZSdy/1h09jIiJMGjLGMIucPy7ITyEta1O9vxNr3u
         9zHWouIT4bkH8ptxgsZNqEuiIZDqmLFeyjO/6EDnXALjKUGnWr09WOhu/9+k9IEV1boo
         OfNfHrseQMaOJ6PEu1pllSECX1UbRkK8ECmF2rn1I6zZxFqK1k1HC5csYLsw7OPZ8b0G
         eFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113770; x=1796718570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxALb/2J0Lopcyg1a50poxtDnymekbd5aQ4YeDQMjS0=;
        b=QjZuW0jPJ3Tol0eU+bSrhBRA6+H8pmS/sap7Rzvhtc2zLTzBFXXvsql/bkcoe2Ibnr
         Cki6jTVnMy4CJHLt3IxoA+mcbtDC8EjqDBqHn1A67ppzzI57MB8mLajAeed8cBx+JFKj
         lKk2uQTBMDZEiyhnT7ax/7gPwSoQI9bkUI9ocNt8LYvymdwhEVH62TrR5WdJi33E9Lpw
         t9fz3vCeWvWF4J7QAnJGEXeMWlvpbI5y86gZqAIA783MKbm5lwiQONchX4+PaLj/Efth
         CHHKSqZernFq5vEi1z7W5utMlPBHXxCYPQYF4Wo8+CFWvVj6dd6Su9j5wexXqZ8WmUZf
         4hoQ==
X-Forwarded-Encrypted: i=1; AL+hErEE0p/Wleh/RTWm6c3pfWAXvl1ZaSm/avNgclS9hjYsznx9W53rxed2v58AEw6vl50Ki6hW6EBF9IAYATUj5HwR@lists.infradead.org
X-Gm-Message-State: APuU4Z84WcZnDbbMg5rbMlkQxbUB09yaTOa9rY29LI3+vWA+gSjMSrLV
	SWl/cSF2UHAnuQZKeCWLVMhpHnqH9TtNiUS0jtnKjFIQ1dUJ+YkVeIBVSOIRnU11TQ==
X-Gm-Gg: AZFdTZeSVtCFia7Z5ZKGdEIqHLg5Sqd2wL4DhkE2pEU68PdUVmlQzKiLPp+J9n9j8K0
	gv2NbZuj48OmUYLPwQRz2FOROV1dm92D1/Vc3yRXZ/VoTDv6MYFUn8+ieBJO57tEZXctUSYlsgi
	4pu2Ggc4FR8+M0En+ygF5hK3KnVBD2NHdxjOgmXKtu6iILJv3EX38B/W4e0hSl9W4R9BrXlNxax
	kiKfPnkCN/WR/eaTLxoGWNk0wztfu0oRMg8B2HUdDiG64pmV3nPXtqpyn3AcZy9L9nPpCvtLRjq
	a5Risfnh8yqtmZ3ZjuUvqhlWM2uxzM9XZh9kI38o+qcQ5k2TY8lYNqIoU1+Yzngts6tzH4Yek+k
	rVS553kmDwcxcvZj+jwDuIrmr3RvQWDrd/GWL6fScSU4FFguLblX6EROLcLN4a8Rn1yIfIm0CnO
	mcCHE+z+EoyxyDCf4IUm0dzpJG/ENK7g+ZJnfBqQRXFePjYWoLaDNARZP8YROzwjviBe9o8VIGz
	WVtX1dCfbDQ6FWojeVTFqQDwi7iKGAuuv5K0+mFnSdcQhKzPOawJJNPuDq5CVn8LmGskQQvnuqn
	mhwVRByQ1Xu3VKUntRlX2Vtt+NT43QKkHeWUQTJ4gJ1NqS/ZbdZBbdwIJR0Hm6R/8LLi5hwaIoK
	k6ZDR3F3hABMF7DK32tM=
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b4f983e5f7mr14789306a91.5.1796113769970;
        Tue, 01 Dec 2026 00:29:29 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm41081844a91.5.2026.12.01.00.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:29:29 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Tue,  1 Dec 2026 15:29:21 +0700
Message-ID: <cover.1796106489.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002931_697356_24EC27D3 
X-CRM114-Status: UNSURE (   8.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC. The EMAC's trigger input takes its signal from
an HPS pin unless a bit in the System Manager selects the FPGA fabric.
Nothing in the kernel sets that bit.

Patch 1 adds a boolean device tree property for an EMAC whose trigger
is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
from it.

Tested on a Terasic DE25-Nano, where the trigger can only come from the
FPGA. External timestamp events on XGMAC cores also need a separate
series, which will follow.

I used an LLM coding assistant to help prepare these patches.

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml       | 10 ++++++++++
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c | 17 +++++++++++++++++
 2 files changed, 27 insertions(+)


base-commit: d35a725a7c96504f7deece4dfaa83bee6a98fe0e
-- 
2.56.1



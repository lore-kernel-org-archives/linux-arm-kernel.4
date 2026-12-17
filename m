Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A85B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kiq90xtr;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=eO0g1RIQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=; b=Kiq90xtrLSdnFR
	8PPGr7xxH+Smo9Vk61rDpmxDUYvkGliiSoRh9YHFw/BliqlakYJuJXLrceYZrnDLNATyGQg16Ornc
	2Hw/3HXc5ph9QOUR4YyhV3Ul08DgbGas4qELv57semyAvmAxoyHImWLIhAdx6B4eUxAv2lBUS/RsZ
	F4NejCNrtjlLkobh4p/Aq36xYNoTdfxjeNlwXZ3S8HNimd6MKMMuc6pMh5q25hxpOPr0oXq7LPAsA
	OQoVrpqYVFuW2lNCagiqr1n5BtSIsjBeVJWpi8e92nZ+VicwqOy5zWFLw+s9bcZPySD160cPdk1BM
	aPMwGzZ7XvjqQlgZwy8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKlr-00000000imI-0bTZ;
	Thu, 17 Dec 2026 23:20:23 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKla-00000000ijP-0xNb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:20:08 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so594579b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 15:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797549605; x=1798154405; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
        b=eO0g1RIQS7fVcrRyvMiSY6L/JmKsri3LWMTAovTZmOcfxUS12iuHEWIu8wsy5OcgAQ
         O4S0323Rgfbi5Y1YImIva3En9n5bPuVEvBwVSzu30qkqsIiVB3w172BwAdtzTEC6w0Ih
         yKSkKsJ0kbJc+UrEskdY6bqCXyBaw+YnFuADzSah60ScKUgoCJ2M4WbdlFRIVrJixR2Z
         fORWIvTRmXcCCvJyzYPBBpdmOl3MTjYBDpPDcEPzQORO67VnDuVNF7Rl2Q8fU5BMLzfn
         Arapz8/EWyLTVI5q6t9j/KxniIJRRUZkKL82Pvvid8GxB2TjcFwmlvMP2Pp+j337L/cD
         DkSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549605; x=1798154405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
        b=oqfZVUAHjBaJi9AGkwCk349kmhFQtL/z5QYGZj+Qmorl2R8t+nnQS4fJECdJnrmFbU
         zoPXGtsGaP5vfH8Guqgr3M0CENy/8rW+3a/VG0ecHnJI1/Hlill2S1AmDjnEUnVIGdNs
         5pvKtoxvU7dXsPD/eCycwOOFsDQmwSjj7oYHafiAnBcOyF6//YaC3/N0pusHJqUS248S
         yyNQDsIovQT+qIdShCnsJsZtxNSPcutfkMzl5woEaDyWdlTc9srkFYsr+eOm0xs7W4sj
         QNEeKJXqavHDdnaKVUibO8aMZ3QE5HgB2PwI/jsmtxZEPRHQyKzqqsfwcmqcWx3D9f5+
         kyjg==
X-Forwarded-Encrypted: i=1; AL+hErGPULcX7V6h6pYQw9pAQl3ITdxbNVkNAyjHiiL67Aa00WciH/mumF1S4qYKrC4LAOkacAX6ZO+3uvLIChTpAwGC@lists.infradead.org
X-Gm-Message-State: AB4q+uF6+Pr+5rE40LgYehiYOaXH+X4n4FcFtOhqIDVWAe1NCBLjrq2B
	lNe2c4YgvWy5+hLicMjf5KRp3S+yfHv79kMFOA4dCcqoJXhQPqHWG9C7JU7ltskJEDw=
X-Gm-Gg: AZFdTZf/yj8YGxxYZgLngXsMm1jcvemyhk5Psr8aP/p04Kc10w8HnQiVRx3WIswvZVv
	iZtrn2i3z+94HioRje3z+S4B38ZkCFCc8wpdFOBuDTEme2DyW2iYy/fbR3n0Jxz/otzIlinMdax
	SCHjX358bScLtw9sGYssRSFy6zjqIShz0lKAmuRY1NvGOr/2D9NwrcnHthVS4thUd6ud0tURx0x
	gjv8Iqhvgtb5zeJ1OvZ8LJUoQ5tA5P/rY0zrstqKjkQ78BtHtfbP46Ls1aMCyUM/UULt1vmiF7b
	fNoP0zH1N49l/6Z0LaNPRvqIrO+ydnFN4PgGpg2GwrDLXtfY3TwT9Vsp+4/CCIhr5RzSQz94zOK
	3svj0dJh6FsAuc/Wy09H8C++ymUCjCD5lnroT4DNTaxcP5905UA3wYn806t9B6iV6dMPHL9h6It
	3aWU70OgWYo7fRN3PN09HDWCcoUmvfMqY0jnysCBxkqvUtYRkBX4POi0r1WWo/Bchn9/MA89s2P
	VE3wEsxbIaEZZDndsl0KQj6tpwgbcz968R8zZ1kiqVD9lBq8VQJ/4uu3H4pMVU7YoWcdxedrRgF
	GsJrD0ExdJi3uCUcoA8gXb4s3I6jXRj9azY5cmSzXk1OlD2/cWBOOy+1e8yt3lTMtcLjKYz1mNk
	38uYLkiwy6FRRhGIeJD/g8wmFce3SuiKWH+dYdH1s08dhG0S6SR3vZ7Gd
X-Received: by 2002:a05:6a00:9083:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f210f03326mr2854313b3a.52.1797549605177;
        Thu, 17 Dec 2026 15:20:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f9csm9573332b3a.31.2026.12.17.15.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:20:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Corey Minyard <corey@minyard.net>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: Re: [PATCH RESEND] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Thu, 17 Dec 2026 23:20:04 +0000
Message-ID: <20261217232004.2324746-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261213005230.3679794-1-william@wkennington.com>
References: <20261213005230.3679794-1-william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_152006_701153_A8CFF804 
X-CRM114-Status: UNSURE (   7.06  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Avi, Tomer, and Tali,

Gentle ping on this resend in case you have an NPCM7xx or NPCM8xx board
handy to review or test it (upstream npcm8xx doesn't have the lpc_kcs
node yet, though the same sizing applies downstream).

Thanks,
William


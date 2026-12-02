Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D7A606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yMMref+9;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bZNKxB9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=; b=yMMref+9vBr2ST
	NwD2xT34DqupSHUEB4HnKbmcjmNaHP9ZykePzsU8UprBxxa87aSRDOA0wgq+hzRKSA22noA8srHvu
	HGMA/bzAh7Uer/vHA4Y9H8EyRpVOyf5cmhb2CoNe6Yu1HQq/cpozwLDI+Ywcwg7TQuUCxzKMuZfRZ
	uea5kPHxENJmFYNU9QvYke+9gWuPYczcAis84BfyH+MhBDSdYGIy6Bm49NFyDYo4aQh9j0pj8bJxi
	qT25UZJ8eK8rNMvDQmgjUFaqiMwvXHTc4qDN07lMnH31OPAlHB8y4jt6gDhda57K8Vg4MalF+3eiN
	zi4F/CbXOvxF2SvDCJkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcZA-0000000AGuS-3WIh;
	Wed, 02 Dec 2026 05:07:40 +0000
Received: from mail-pg1-x561.google.com ([2607:f8b0:4864:20::561])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcZ7-0000000AGsK-2pc9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:07:39 +0000
Received: by mail-pg1-x561.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so6292844a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:07:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188057; x=1796792857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=;
        b=0ecppINY7RF/KMVeySdi5/r9AMgGfrWJ39qXq6C9P0EXdFHjrO5HyGK250EgJvx88Q
         sVSnpNWHg53TX+u/GJjJGG0qM0aQ8OhDtoAZPuJOX7RpK+yqobXSpnPX/g/98EvAZkcn
         +8g6UvWlERttJ3hh9KKaG+0D/ox07AcUJ1tS4p4Gwe/Lg/N9OhmPdJaDYaZVINk/TMAY
         gLP+d+VJQeH1IX+ysuGmRlrhWaSIEPfPtIiGBB80pg9oZ0Qs678NPXcy/YUn4og+wkzr
         kdFODr9j9BlJG7U7MAfiQFtB+ZNixzwCgwCvkW0PECUpEy/fUM9H8kIef4UOsmohJTwc
         gR3A==
X-Forwarded-Encrypted: i=1; AL+hErGz2JzbQ72KZUhnOcEhDevhM3JmHhgQ1vn2aGZ/fIkX7vLdVbLpt2L1j55ttgls9jfYLd7ZNnG04Z7GrlrmAtQ8@lists.infradead.org
X-Gm-Message-State: APuU4Z+6+sk1oZuOXq59VfAB9goUGjvk/wion1JLm3MidkmK/CSiJBQ0
	YBID3Dia5TsXt4Rh4nrcvPyApXyzxYhvaQuFflzyubRaiHBCEa7D9LHgUzfEkgS2S/+xb+SpYwu
	yddbEOoED3HeDXL8gvYSTRBN9lVyVB419sBl9bPnWHwGCAylZ3mDPRh9cvefI6H0+xfhk35MUbB
	HfLq4ggRBp8kY4oPuHQoP+3qIVTUWYmjsGZ5Uj6f3w3qWlHOZXCpL7rXg+PdJRaU1Onpds233z7
	721fgh2ztyjS0WN7Ga3A3kuA4gL+LmTTA8=
X-Gm-Gg: AZFdTZcVs/9kZl4LMXFy4LZDtw7uCpUK4cc3o2ISmOxqRB3MQ37aPN5h5XKx5Y7f6X+
	mJ4jjtdOwLp1vAx1Z04ndUn/MtmL9fJn3+jcI/WVCIud7zsxgyGK+DGJeq2NSQ0ywtnoaW0FUzQ
	tsp5l6cd2gFsBM7F1hIh8qX9rKKQjsrwmxAScPtQmGcIp8/EYkfaehqP6g/nXsYVo55qF6tPuT6
	xWKmBSBtLREbiG+WJnnHi09HVMikSLKedqf91OfZ8uQaTmHQtYAnZbGOy0P1IpZZlz3bPs6dRtb
	CyR17naU2Qm/bMB1DueO1BQNaYhiJctlsLDDj/2WaxCdivEXMjHdPZsS8dnRaTeKO9xU7o2L5gY
	bRX00cYWJEc7EoXWcr/1Jc+J0zadXGJPHAV0Q7qVxCtK2nskRd/iDSccu/3c+QEZKBBmB3DGavm
	P62FVxfc/HQgJ9o27pgRxv8fQgDU6hFeOYEmPrPfqH
X-Received: by 2002:a17:90b:3d8d:b0:3b4:1982:473b with SMTP id 98e67ed59e1d1-3b41c98a120mr31319434a91.18.1796188056718;
        Tue, 01 Dec 2026 21:07:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae59fa2sm24295791a91.8.2026.12.01.21.07.36
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:07:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso9694519a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188055; x=1796792855; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKRJvQwd5w6Y8zvRDiidB7cuncw3i82kBTUcwUpFtbw=;
        b=bZNKxB9va/2ca0g08rBFqJv7t1RFRwVa5hYy0KoPa2fwGQHaPDScillUtpxju6togi
         l1hrjDBZyf3lPR4mHZLGS/vwGIgaYNilXWpf71dbgk1FKwQmwwL1RbiSzvTURvkvc4bX
         SmunjD+NNxpHKObj9rxRZbUCPdGC4y4x9Jbck=
X-Forwarded-Encrypted: i=1; AL+hErF6vG2I4jQKnP0m/+ig4P9QMyTHV8RwIgKqA2wgNGIzHqe87nBzmw9him5FoOF23Qvn80MsIbeYv1VZkwfbphDi@lists.infradead.org
X-Received: by 2002:a17:90b:2f8f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b41c98a3f1mr34046343a91.19.1796188055099;
        Tue, 01 Dec 2026 21:07:35 -0800 (PST)
X-Received: by 2002:a17:90b:2f8f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b41c98a3f1mr34046331a91.19.1796188054689;
        Tue, 01 Dec 2026 21:07:34 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm45326054a91.14.2026.12.01.21.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:07:34 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: bcm2835: remove redundant CM1 LED node
Date: Tue,  1 Dec 2026 21:07:32 -0800
Message-ID: <20261202050732.4065873-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122090754.193072-1-artem122novak@gmail.com>
References: <20261122090754.193072-1-artem122novak@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210737_799744_6E562DAD 
X-CRM114-Status: UNSURE (   9.56  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Sun, 22 Nov 2026 03:07:54 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> The CM1 device tree include already configures the activity LED
> through the &led_act override. Remove the redundant child node
> under leds, keeping the CM1-specific GPIO assignment intact.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian


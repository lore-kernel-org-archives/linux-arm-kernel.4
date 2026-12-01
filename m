Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FF3606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dS4hZRI7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yMEBmQ54rpQTHzQ/lxQ7Vzqz+KEEe6JtOLTsgaLxncw=; b=dS4hZRI7eSEiFd
	lqYhKuXCa2Y/N5sKd/OHuyW0hDWO0JltT/zryHye14BPAq+1dEiMQGZaWXhMCPTdEEwEgc0jxarAG
	oGwqyg+iC53pQ8Jtuqr4ejX0CjGIp9hRn3uhhdKN8jbS0PNA+DTSJADf+rRhAa5XANbr8XU1391M4
	h03PjU9v7KkmNnIn/koNQZ1Ar5bbta4v+18gIJ7IXNM9wPSW8+B1lt1Mk+mpeTpt4JB8wHDm1/Nj9
	ULg/FEcdQK0vDJlpqs7B1yClkkVmIg3V/E0rFk69iIW/ffTd/WxNs60akqlrmeypkKv2pizmoypeB
	DudKsjvyjfgAOA7vqzFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJr2-00000007973-2mKA;
	Tue, 01 Dec 2026 09:08:52 +0000
Received: from mail-wr1-f48.google.com ([209.85.221.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJqz-0000000793u-1QzH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:08:50 +0000
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7013463f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:08:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116127; x=1796720927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMEBmQ54rpQTHzQ/lxQ7Vzqz+KEEe6JtOLTsgaLxncw=;
        b=0LlOA0TCJoB8gG30cVO0kSaXbS04/R4V3CV1x/snwTS7Pl4cWPncAGe9T0F+hwbc88
         j1bX/e3KaKAcKf7nlFt6CQ1QGELXWhtRkOMB6fgzYXQoTBdJpW+NSmzX8l2BLy8W/NI/
         96BmGhXHS4vCiK5hvCNlAHLafZoqoVOi/I/99zfSJvXgGdFfvy7CAav0TQ8teGU58zhh
         2+DOErXnMK9HtjUk+4seCOrA7aBF6FbpKA/T/j8UH8MOXSF5J6HuCLPqsd4/5d7HhtwC
         xALlAPYuBsYTR1DUvI1cHR/4ocZFDGPajtsCSjFNz2GQzQwcc3R9uIcFSBLx4rvnY59E
         hRIw==
X-Forwarded-Encrypted: i=1; AL+hErEmZrJKfhKrfW/08rIA8Pz26n3o9lK1+ZoAq12L+gpphfXldJs7Y2g4dZfwun36OKgyutpbPVYs7lYi84AJ/tKc@lists.infradead.org
X-Gm-Message-State: APuU4Z+wD9pSRGuP/tCv6kZ04i5fKWL5bRz6diPx198M985pj7XDHxtg
	hLe9SaIfc/slYmqtjoetWMqhOTwHrSGoQmfZWJLm24bg5TqwweUop/43
X-Gm-Gg: AZFdTZck04Y60dZZ1zyHC3sNSLjS4irWIXQnPzL12dtwU9hUgfY9imfZdBIWoKqRlBe
	fpXfchq2qXpYGNJp7JKSSeuWivPzKCnmKpJ8XV6zHFNOvwLH+DvJulM8kcqycV4hsJcuZqUrRL2
	B4hHL91lWIfv+7ZeP4fUOjSe1nPq3M/w3AbjyeHV2NNzaogZJnRZ7HJNYNIuHltaql4IOvsTGHi
	ac8QcsP2uL3mr/y9yJJxhnGkySk0/aImgfDCBfeig68Y6QkLWGK3R4g7vZTeoHbXWLKPEDi7Hmx
	uWo5naTOFQ6UaeEXmbfao8L1O9vkuUlhiO0flwnlDtHB0RMqMf+uJ6GrGu9E5eJhApTUNEgfE38
	tu1i07mevsw2nx1EejqS1EVapTbmJD6CfmWcO0/HZVJlx4LQjdAVlauiHZFVhHAP3IsE0VXEsnX
	wghwqdd2mAgcByGWcN+Z3AamfCBHKq0MXpWpUGb+MO5fULgxb8RkVXEWdSOHHhz0vtx6ma/SYec
	pmvPWI/ZKE5mZAUGNh2Y1KnKZL1wv1HJhQosomc8JrenWUXntcSgQ4ex50RksH2gW5jnPYv9tkh
	QLOo9fCrdQ0Y8DUvIOWyQto0FOuBd47TsJpd4wE6P3jlQ+72qac66yu1AZaGZAARMV3rDQBZyJ4
	rZXzRESzV6tX33kMHMucAzkCLpcTiT94pO5jbo+3PZFX5Pg==
X-Received: by 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4aa590a4fd2mr81075268f8f.24.1796116127015;
        Tue, 01 Dec 2026 01:08:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm79754364f8f.14.2026.12.01.01.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:08:46 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: cristian.marussi@arm.com
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	sudeep.holla@kernel.org,
	philip.radford@arm.com
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Tue,  1 Dec 2026 09:08:45 +0000
Message-ID: <20261201090845.126033-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129193702.3730319-1-cristian.marussi@arm.com>
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_010849_384726_A9C774F9 
X-CRM114-Status: UNSURE (   6.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

Works on the Khadas VIM4 (Amlogic T7, firmware 'AMLOGIC:' version 0x0)
with next-20261130: the quirk is enabled, SD and eMMC probe again, and
the board boots.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas


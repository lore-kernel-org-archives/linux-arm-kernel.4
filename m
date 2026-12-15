Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94263606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S0Je0Zlj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AAdl8bm+hUB69ic0n5r7MA97fz6fotg3gqe635oOCpo=; b=S0Je0Zljyvtlpl
	6IwvwziqMBP5Mn+rtlhk7PgbCprr7reuTKuDp9WjKzUHMpeMdFdY5M3hap+aYSJoZzuIrYK5igisi
	oTm5eklCGqmX3CG++LUdEc4GUjlNl9lDrA1iqYQOJvz4bOK0HGg2dVSTdc5WCq+iGcMtSgrz5QPAE
	1DPJI8rRMHTL+1WDNlxBH6coG7IK4i51mcHWQDcjysi6cpn1RqbChlW/5ogl6U0Xusk9EIMQv10EU
	yM602dmysK9eLC/I44B4W6/vtD46LdOzKYJ4XwkGhyCDm+wqzG1BdVZh+rkSx15tV6jE57Fxe8UsS
	i3qBpyi7oq/t3+t8pogw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbTK-0000000BmmY-22sa;
	Tue, 15 Dec 2026 22:58:14 +0000
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbTH-0000000Bmlm-2fsm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:58:12 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so13329235e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:58:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375490; x=1797980290;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAdl8bm+hUB69ic0n5r7MA97fz6fotg3gqe635oOCpo=;
        b=fHsHTCH3lttT9klhh8GY958uUdlgnl5GkQaTdecLPgW+gi6lX0r3J40WgOfqeYsZPy
         bslF8IrrDqDFPTfO/3Hwl6/mT+QkCVJiQht5BbxX0qAYefRcV4ZrtQ3jdXq8pTRXXFEz
         ks3EplZTz4UmIYyXuMDNXRHoS/8RH+L4iMe9rLjLQlaWWo494kCVGjEmwdNHEIpRk6RK
         4l5y858hH9sQ6oyJ2kXj6BmvfQ6BQ+QQQJvMp9WQo3gB1pqJsZHO/m78dVbQncQY0TEa
         bXlJr7X1sznTGQofEKXbQ/Tch6yu1DbCXsVrs1KNFwOq1ELDi+/OhmvVuud8KyLmi8qs
         AbbA==
X-Forwarded-Encrypted: i=1; AL+hErFy7wE0vd9gUeXmw7zRJmKESUBYNBoyg9BQIeRkPY97mA/EAqX6MgVfdppr8kYedM1NMEvEuL5FYPjK8l95Dpxm@lists.infradead.org
X-Gm-Message-State: AB4q+uGemzFeP5sLi0jz9KQPpw9jACY/VgwKltSztDVS5Eyx+CPjHIw+
	VMT2oY9TaB9ZImo2iB9B6KQAbm90+cE1+bzrM/rwh4r+clUG5Cu6scvQ
X-Gm-Gg: AZFdTZfk0Pf8D57cl+rR6yP2LKDsB96JYaOqtCmbvjp1w9ityt1a2douCLiXFWfQJB9
	qCwWQqrGzDJ9nXiaeJEywAlaBNA0YqbUyOc3i0Oby6+EyL+MUd2aEg+GcrzEytS1d6PeTYn+rvS
	u4OLVRWZNZzbu++Y3Ltvnrg0Pgo/lMWJnXHlFLv38FLdPAIC2CwNCbWhNrKFPmlpwm8OoJ+h1Jj
	9v3j4ITq01bc2mfcn+JEfBCc5CaX/EOP0oRKjq26BAqbsqug5NW3o6FVDveGPh2OIjqrMgMODGv
	44BiDirOhk9NkZ3mB562Eg8hUlzlRVMnCex+BdBGLbbzXd0UTM+zg93bFtRF0XRFEr1KppI3EAb
	+MzZ+B9iDnmYpGwRwTL6KmeK7AmvqkjCMLQ0FfuxGIkXY/z7/c+I2zVnzzsMdTsVsFZ1zN5bRsg
	facetFvGGomwpzDBknsfRI23bE6u0i7RyRwo3/zOvvILFvQEtMfnDrWP3zLKiebQ8wGPoNONPY+
	tH+ibKHUWpeTtDuzmMb993ik1ROTvs9FfzeHlmBNWDVr1lZTH7WgcMib2RnCWdWqnFnfE9UKQBt
	bWt41GlcKrYsOk1MFAvq57OnQHh4LnSyKt/Mx4zlt6MZLwN9cHc4SW4OCXb7qmgNGP6P28W+K/s
	THPN54O7FVmqk5dRrxjqpQcfJ
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd936c9588mr7355895e9.29.1797375489682;
        Tue, 15 Dec 2026 14:58:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm273577235e9.4.2026.12.15.14.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:58:08 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Andrew Murray <amurray@thegoodpenguin.co.uk>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Date: Tue, 15 Dec 2026 22:58:03 +0000
Message-ID: <20261215225803.459886-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_145811_705505_B64A89C7 
X-CRM114-Status: GOOD (  11.57  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

I tested v2 on a Khadas VIM4 (Amlogic T7), on next-20261215 with my
unsent T7 PCIe support on top, and a Samsung NVMe on the M.2 slot.

With pm_test=platform, genpd switches the T7 PCIE domain off (its idle
count goes up by one) and resume works: the link trains again at Gen2 x1,
the NVMe comes back, and the first 64 MiB of the disk read back with the
same SHA-1 as before the suspend. No errors in the log.

One thing: suspend always prints

  meson-pcie f5000000.pcie: Timeout waiting for L2 entry! LTSSM: 0x14

0x14 is L1 idle; ASPM L1 is enabled on this link. So the pulse on bit 12
of PCIE_CFG0 does not take the link to L2 here, and the DWC core goes on
after the timeout. The T7 datasheet I have does not describe the
PCIE_CFG registers, so I cannot say whether bit 12 is the same on the
T7. If you want me to test something for v3, I can.

Tested-by: Lucas Tanure <tanure@linux.com> # T7, Khadas VIM4

Thanks,
Lucas


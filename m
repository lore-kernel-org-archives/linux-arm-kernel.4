Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F2160DBD52
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UvSY0bGL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=; b=UvSY0bGL5FL8lU
	aQdA1G2UjSsGXYvLOVNe+NivTSHxwgZXBK0c+kde0ipYQ2fPM8YviTg0pGPY0E9De3e0+uMlasfaj
	n+UPuA7UqgNYcSy4wXQ6hTAEWPqkqbsuzGOi5WAWgE72AD6qmumEVQZGN9AS8A28G39rl1JRDndCW
	NTKjPUl5zBVHl9GQfJj6xNQHBRJ5AVKOwEPnTzw+VB6xvOwiAZEk/xbTFWsI3PfICaFHkyc4zYanl
	0R47mJDPD76Y0XT+Xa9w2NvMz0s+WpEnAbCeOEAwY1jCvbOtfPj5fSBITmknkpEKPTdeKuluXrZGh
	Dz9gqll3wBn65sihIG7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWt-00000008qkD-3I5b;
	Mon, 21 Dec 2026 17:50:35 +0000
Received: from mail-wm1-f52.google.com ([209.85.128.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWV-00000008qMj-3htV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:19 +0000
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so143985e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 09:50:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875410; x=1798480210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=fq2Dq6NGoz2054lWP17fxzDFYmycazSIUKCODuZtPjykYnWONZUbVNI6pQNB3jxwCZ
         BO5vAuYIle6OQ3qajYzEfjCi/MVA5ZIRe8nVlouz2AkHBdrBw5+iEg4OD16iCm6zX/6Y
         +mClG0kRB3w0g3Xpj6WofgmugXIGPwZt5kUgWDuvDwh6mo3h2dcgfwbwo80p2eVM06Gu
         LlhNH/DysrIBNGofPPzJ/HELqjlylXFFGByVLhNajzrksEsv3gBc0ap1TyxyicQL7LYM
         iqL0+bk3ckdJU8dEMBYZxOIBNSFt8bW1vhaT0d5DrLGIJ7CDd40YuC624VFGUz9zkd8/
         lZOg==
X-Forwarded-Encrypted: i=1; AL+hErG5Sm465HTw3TtuQXTf/+RhkhQ+9rDNz+XDjXXwqiw4QuwowhRg9vYZCqGnN3ELKnj9If912IvC6RokshtutUaV@lists.infradead.org
X-Gm-Message-State: AB4q+uGg+VAf6kvC3YMMTa3BI8lIfn3o6M6DGxRDjn7OF76enyyOrz2h
	EsEhi1zXKuSEnlymuaPQzfcFI8rzD6K3D7K6w1ps1LFgqIwj9Wznx5wV
X-Gm-Gg: AZFdTZfbAJMxwv/BZdEYmAJb5hx/RgJACk6Gt2mkEtYN9W7vtY2XfTz2QjQPo4qfcY1
	cxoNfvXsV+wttWAA33Mm9Yq6nfaCtVssvqPD2JyR21BYTQDnCAdR0YHi/xiofInphBVj11djxCw
	raiYve7VQV5LzHlLgQHaBUpvT7e+fYeEMWD65Ghh/O5SRSO84jsjI6xqC2ZHmxn85Et+9X2kAD8
	MB3GlvcrBt1XnZmogsuRCL46HKDBdwFl/ghqwD074NblKUvhkBU7TjLG3ExvWrvtZPqAAO6kM1F
	0hLclyptkwXT0RMRAcfcxhYpd4ecT1AGc3WkCpJ1xF3+ClZV7td2uF4z0Y/8qBNDDID0JlZONjQ
	Ml3MJQURsIi4ms7vfmxStLxMYfwKU8SSN0bOH2dffppHnuJZ12itqEXFTrwujXsfc/1DPj9JUze
	phJ1tpr7zmOuNn9QGyE4dbUMVJNRiEMjO66JnRespXy1MdlWTd8VUNAHVlbNmVXtbkw7vdj5cxl
	XtQ6ntI4Pt6EWEw36fa91okXaPI+TEMyUG7j/ozg9f1hRxMGNMlM5NOjRHuRVb22WJywM9lzpfY
	utzjcqICN0/2efn+P3F92jo0MHsdkrzVQQteWUbh0Z8BoWFz5J16Gd1GdnMd9WbAWhIuOmA3Sgn
	xv5IdQVlyKoKtA0EMLSknC0qt5sOYZJZSsIXdVDw0BKqteA==
X-Received: by 2002:a05:600d:82d1:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bdb24ece4cmr139962265e9.4.1797875409759;
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm72973945e9.13.2026.12.21.09.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:50:07 +0000
Message-ID: <20261221175007.478937-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095012_017653_F4013118 
X-CRM114-Status: GOOD (  18.13  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas


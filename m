Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CA5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 04:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BNnn2WJL;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FeR/uDAw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=; b=BNnn2WJLaOTBI1dU4jAvKQbItG
	9Qp8OSKTbbLgsvwMGjbm68lzFHRI9QeK1RToTd10eK32DMSznYxJ/myHFWCQDQHCb1lhZInxWjtjC
	FayIKOvRD6tTlVz0g2qOLr/Q52ea0k2hf1bqXIuF1ogfIQK64tH/P5tS/t8HDtwl69v+fxo8itzVg
	aoZsNwHZNlxzsSG7nmd6sjQ1F338hK01Jvs+d4mV6TpX9X0sxIV/si5vqWXHIfIMhKHJ2o10FIBGE
	e8MUWDXNa7sR+nm3wJ+J5m+wYxDDlZBZWSD4tFx9DV3jPggYNzjJvvQL+kpjYh/R9Cuc2FNHpgb51
	ALye1V/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVTO-00000007BIb-0SNG;
	Mon, 21 Dec 2026 04:58:10 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVTJ-00000007BHo-2zLm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 04:58:07 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38aa42d64daso2286191eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=FeR/uDAw5fgs8WOu+scwEbZk1NBIwjmYipEVuYhgMKfCaRHT5XiMG5YKBweCh7Txkk
         vgoztGKnT/7asA7lO3ekDYlNE4vuvwaZRHrUDhFWCpKjn+Z3bU0wUhKnIKB2SSz604Hu
         wJ716fTB7SZtbSyWDTJyCmeBWfzrL1/PGzYX2cjsu6LjiYZdKQncLSJ/p/AqKv1i1Kyz
         FBBR5/fky47bD+zmNzPZh9ejb9bfoS6HrM/wSmubsldUOfWcA0O47vwprG4zQ6OPggQV
         Zez4pBD5oxDKKSggZT7PBseGKvkXHlgOzPpBxE5iTYpNEaSpI452Y8uUWx2jworJ5uvX
         mHkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=scX3YlK9rLaXBfM0Dtbvwf12wGgUY1Jou/0s2+5VNlnzLeSn0eCJPlE0VxdvBwLGYx
         hZiary4bWJLD7J4NpKETUSahlXOYp8/JrADNLCxNDy4DWitg9Nrvf+F+THyo08cZ9x8s
         xcpfxyV/vn9KXA3aIVApuWNddBV76jzCu1fkVMPvzc98zD8+U4gPgMRQUmu2xzo7wVsr
         rXumb9bMBGZA++lM7hfInC9YnZDrqE+3FyDizRahKeHo7f0p8cxqhrDBE4lS7i8XrWyL
         U3/9nK1s2nUDSuxRUZ/ZYM0mFY+6XqfvJ4JhFJsoFK+lf5MpYlIkvC9Ti2rtbljO76SG
         nQlw==
X-Forwarded-Encrypted: i=1; AL+hErHisH2Z9izU99Wj1fQPg0S3ddsOitzB1CWJNDMZUWjuSXMNAXf7pH/47qCiPRmlgcq1bEcIjXSE2LrmDVa2+3iN@lists.infradead.org
X-Gm-Message-State: AB4q+uHRBSiXDacsuU9WaputlHYpEDWhqLOcT0sDL0nvoxiKLvfI1Qgw
	qThWKFgzFBuKP8zJPYrWYxPynE9NoJeUlZGzxqQolaHfOiJ69ELzbUe178AXKrZKBp4=
X-Gm-Gg: AZFdTZcBxYVHFX1QbexBD3xUkPA+ygBkFm1AIiZfgIEp+0T8hQj2fr3JTZqinZliDq3
	OuFyOgfnS+uhkGDPF8Jc/fQm8Xp1t6SQ0MWhnxxDojTT/4E2FFzzwnFi/AJOp4xj7HR7nP6/xG9
	vzqWmykXFIqUCevOdLh8gKUzzyXcDANHOBGNOR5yQ7XfLEcmoefGDTD8U9LwnX3/UrRA6stv5sE
	EHKNE2OcJRt6ZVY7aZSoSPsZarh/VsPajS9uwcvtEZ7kSH2cMeYHw1uHEWYkXlwgrODdvqkMZ+l
	Ss+h/7Q3V/GL/RkP+pzPdZNetNPv4MJQT/w3gheMGafLts2UW5bB51gSZ5cwWOzHO/ST/7Azn7E
	IkS1xDmdpTRPmbCFohsesDkV31F/em52XgUKZ7ZHwMfGTB1cos4mWimHmdZNSCzez9TMA+iXCud
	RP3lmgIKRr7Mapi0S2txSSL6BSi09ZThF54/oXItibvMifKgfg2dFz0naAQ9Ix27FqO+/RXVqeP
	4LfcFfBm1SxWPYmKMj64R6TbT0ZB4pkVOPUHyQmJitjmwYsdCS96O+mVc83YPK7cjkuR/ykYEJn
	QGUVFrkxrU0SQtaLcOTyvc4OeuWGHPD/hJrU1t7kHp3Y9wtz3FOG
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_205805_761128_FD2506B8 
X-CRM114-Status: GOOD (  11.88  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh


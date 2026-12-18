Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBDB606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CLIDlGHi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO+SQPxt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z+ktUMVJzRFNVm7ZVLpYrtUHdsvj/QWR+gwuuzYh8Xw=; b=CLIDlGHiyZg2AoX4JnX7DjocBz
	wwNnJ/v9WrURaEFfzLBQjEU/lCijk56MpY8+6dhBN3p4whI63rk77TCDfFBMKMCcRGKXMnPpeczC/
	d+L/ez/uxVg/Ocv70MPxH2zyKdpb/8OES8oWmwAJRcqEmr8BZdEW4Uq5+ZXHMImYTwqSON9kbJHsj
	JE2fgLFx0h75tzaSfnKeyESpKJPkyIsz83aemXZHc0TlpJlMJ84zOGr8PYFcayREGpkNV20FQi0tg
	aYoSX956JDjtkDiTALOW2eXrEjUi4CcxC1vdPryzn3YwUvvOC2fcMP39UIWDlGHdHRs/oAufElLbj
	bkhJIa6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTj8-00000001hBB-0I7Q;
	Fri, 18 Dec 2026 08:54:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTj5-00000001hAN-1jeP;
	Fri, 18 Dec 2026 08:54:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8895041AF2;
	Fri, 18 Dec 2026 08:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1291F000D9;
	Fri, 18 Dec 2026 08:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584046;
	bh=Z+ktUMVJzRFNVm7ZVLpYrtUHdsvj/QWR+gwuuzYh8Xw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZO+SQPxtGku/crrh52QqYOMg9WJnsS8E9+32YD9LNyrUVyWq/hNpCf4+TuM5Q5Lhb
	 VNkdEw3A6hxCp51sh0OnjzAXraqH/xO29xWZH8VUc6S85gi/3X3HU+kIsaaNniTDtC
	 UZidTMVDoJioA/Bt9RoKtcDmqFTMHxzAv0K7rARMKliX8DLJh6vwjtMZxKPYhbYTE4
	 ADY1E+EgmUSnJCzrGEH9PmXGqBbDdjfSCLizoLNfM8PdgOYe+JYL+fLD5PTT2y9paP
	 rV1AhpOkcidi0r/SuZ+WfrGlpeQDNznPKqKxj9EeWALbxX547Zrf/NNf5LvaG9JQkM
	 9av7vwvzPRedw==
Date: Fri, 18 Dec 2026 09:54:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Amit Kucheria <amitk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-phy@lists.infradead.org, Radu Rendec <radu@rendec.net>, 
	linux-usb@vger.kernel.org, linux-crypto@vger.kernel.org, 
	Viresh Kumar <viresh.kumar@linaro.org>, Abel Vesa <abelvesa@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Will Deacon <will@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Lukasz Luba <lukasz.luba@arm.com>, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Robert Marko <robimarko@gmail.com>, 
	Frank Li <Frank.Li@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	linux-mmc@vger.kernel.org, Guru Das Srinagesh <linux@gurudas.dev>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Thomas Gleixner <tglx@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, iommu@lists.linux.dev, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Robin Murphy <robin.murphy@arm.com>, dmaengine@vger.kernel.org, 
	Thara Gopinath <thara.gopinath@gmail.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, linux-pm@vger.kernel.org, Wesley Cheng <quic_wcheng@quicinc.com>, 
	linux-kernel@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>
Subject: Re: [PATCH v2 09/22] dt-bindings: crypto: qcom,prng: document Camano
Message-ID: <20261218-super-heron-of-relaxation-31c2dd@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-9-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-9-05cf157bf454@inferno0230.in>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 11:06:27 +0000, Aditya Choudhury wrote:
> Document Camano SoC compatible for the True Random Number Generator.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/crypto/qcom,prng.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof






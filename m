Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB35C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5GKImurK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r5FRulEf8bnlhUS1xajg7Wkge0BWHTV5oVZCMCSKMEY=; b=5GKImurKfFaA6W
	DdVMIk3AtU2G+u2nH0IJ0nreDGJ2OevBA7AbEYvKT8mWoKMnlipKTzpyW0hZW4Ij233hQUIIWuHtG
	Bs7TWoD5W7GgVzXK6Eav15shiD+LMtwPl0f78e8qRUcoGuZk2ILt5Bzg38vG2oYFz2SMzZ5VKrz+R
	JIjq8i+sT7Bc1FDbUVRXelI0jy2e3bOPjNALIKsX911sLMCQbs2xOaRw+5lFticL0BKpChTGVz0YO
	vyiM2DznxnXHOR/FAHe0srvbRRCsJ9oN3kA42kZ98mutmEx8QVtz+mClGjzjYv7qKqv34EHRXMsfF
	u/XAUACnKhwt4/yEIrtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIt1-0000000CKWY-01k3;
	Wed, 09 Dec 2026 14:43:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIsz-0000000CKWK-2s2Q;
	Wed, 09 Dec 2026 14:43:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1688612CF;
	Wed,  9 Dec 2026 14:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E7C1F0092B;
	Wed,  9 Dec 2026 14:43:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] PCI: meson: Fix potential use-after-free after PHY
 provider removal
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261118-324f82bd41-pci-meson-0@mail.sdu.edu.cn>
References: <20261118-324f82bd41-pci-meson-0@mail.sdu.edu.cn>
Date: Wed, 09 Dec 2026 20:13:04 +0530
Message-Id: <179682738418.82809.5399257347063075684.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1329;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=2JQa3VqKEaNfenfuLAIADc9pR+2v/i5LrL/+34SygV4=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGWj63QhlyqwdkI8c0duP++60Q6qaeL8PiQMX2
 WAnamDrYriJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxlo+gAKCRBVnxHm/pHO
 9ZQ0CACoXFDWsQshi7r1cAG7f8z4lLTiMzf0D2iWh5xre38YfOOp+g+MRLDtzFQFERPqJWjbZeV
 H/wp2q8Ix58Iyd28skiA27ZMKEplaHr1V1O7pm3pDj+t99uXePKDcbHMPdrrBPvKkFde+gqdVld
 YOfBFC0/CIAM540POIij+8oBh9zXWnNDbzKvOGpYcSHpxYIi0oW3uC3+Zeptzd8Qxh0bg7iZHeP
 qWzAZg8qoIDBHPxpIhMURf3SVdejBEyFrUAMOm53TD0Wiv0P8y1PFEGmDMbvEVk02X7C3vaO8OD
 taRtKJIT8vZeQjt/OBOf6IlLCFsiT0Z+L+pqHjdL2kqP2P13
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-18 22:28 +0800, Guangshuo Li wrote:
> The PHY reference keeps the PHY device alive, but not the provider
> driver resources used by its callbacks. Without a managed dependency,
> unbinding the provider first can leave meson_pcie_power_off() accessing
> freed provider data during PCIe removal.
> 
> Add a managed link to the PHY provider so the PCIe controller is unbound
> before the provider releases its resources.
> 
> This issue was found by our static analysis tool under development.
> Fixes: 4b0dc84b2939 ("PCI: meson: Add missing remove callback")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index 8559d132dcde..251673bc5963 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -401,6 +401,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  		return PTR_ERR(mp->phy);
>  	}
>  
> +	if (!device_link_add(dev, mp->phy->dev.parent,
> +			     DL_FLAG_AUTOREMOVE_CONSUMER))
> +		return dev_err_probe(dev, -EINVAL, "failed to link PHY provider\n");
> +

NACK. This should be handled by fwdevlink.

- Mani




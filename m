Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8009A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QEqIyCaX;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VMEpxIeE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j6r4LGtBnfAPSd2XY5QHr1++xzEPqNOsU6VIn897IrI=; b=QEqIyCaXz/oDdx
	CvWNb3t5k2g2HcFqgwE4MFRtlOySFr41b3fXkab5vfyoeCtRc2tnQw6dyDRdsSIRkMlFlicBBGcYB
	D8MGNAyB/HuumbkqnmvWX8OqJdC9zCGOGjuCJWv1nT4xitky8ve3qbasQtSN/hgmjAokjYgyx21Hj
	5NYjjd6BeIc3iW0vcICEwOlW6scVEnHIJK3YnzdiF/jsR+tXMsaiq8vUydxbvnVaEYypOVKVAEEBK
	7+ilWouBg1MO44eb13hfm1LK2TUZ+z5UQmaR8f/LfPCGxsrQ4XEXyzCYz7UeRDPAzSZa+NqQrOiKW
	gwjd7NO//D/LdnlbL8gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqaC-00000004TWh-0Khi;
	Sat, 19 Dec 2026 09:18:28 +0000
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net ([162.243.161.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqZm-00000004TNB-3Ony;
	Sat, 19 Dec 2026 09:18:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=j6r4LGtBnfAPSd2XY5QHr1++xzEPqNOsU6
	VIn897IrI=; b=VMEpxIeEO1eyNTvhycYRrvcLTqZ1Lv3AGdmdkKW5P0rrX65RBy
	4FHmxxV0Ziu3la0EUPf+oNTHiKZKqq6asF63+I5tadYcWPTbBMgWBD83kc7Owvp5
	MsbdnpZlFojvKfjKNRbYvRKcX99zyN9mErFt65c6+HzgQgBhnNxpZCV6U=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAnsr3ESyZr5WQCAA--.6525S2;
	Sat, 19 Dec 2026 17:17:56 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] usb: dwc3: meson: g12a: fix remove() teardown
Date: Sat, 19 Dec 2026 17:17:59 +0800
Message-ID: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
In-Reply-To: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
References: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yAQGZQAnsr3ESyZr5WQCAA--.6525S2
X-Coremail-Antispam: 1UD129KBjvdXoWrur1UAw4UCr1fZr4DWFyUWrg_yoWktwb_uF
	yrC397Kw15ZFsIkFySkrnFyrWUGayj9FW7ZF1vqr18tryDZrn8XF48ury3uFW8uFWjkrn8
	GrWjvryFqw4akjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbh8YjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402
	YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFWl42xK82
	IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUg_gCUUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgQGD2slsS91wwAAsp
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_011803_870284_A64A0F8E 
X-CRM114-Status: UNSURE (   7.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for missing cleanup and incorrect ordering in
dwc3_meson_g12a_remove():

 1. The OTG ID interrupt is requested with devm_request_threaded_irq() and
    is only released by devres after remove() returns, so it stays live
    while remove() disables the clocks. A pending ID-change interrupt in
    that window reads the glue registers with the clocks off, causing an
    asynchronous external abort. Patch 1 stores the interrupt number and
    frees it with devm_free_irq() before any teardown.

 2. The vbus regulator enabled by probe() is never disabled on removal, so
    VBUS stays powered after unbind. Patch 2 enables vbus only in host
    mode and disables it on removal, which also fixes the peripheral
    (USB_DR_MODE_PERIPHERAL) case where probe() used to enable the
    regulator even though a device port must not drive VBUS.

Patch 1 also removes the race that patch 2's vbus disable would otherwise
have with the OTG ID interrupt thread.

Haoran Wang (2):
  usb: dwc3: meson: g12a: free otg irq before disabling clocks
  usb: dwc3: meson: g12a: disable vbus on removal

 drivers/usb/dwc3/dwc3-meson-g12a.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)



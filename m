Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C7A61395DA
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bWgBmZgL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=; b=bWgBmZgLOOTTtb
	JvouODQ/OvhVgWkGw6J55ao1gpogL7LbtJOyv4fHcaOFopljH8tj3DkHGqVTl07nncs6YUMFE/KO6
	XQcNdq/00+om68XzpWAqeCu3NDdGwZDynzx+fQ3btiX5ZT8gnrF+imL5Nt9/XVql9+RFK2wEBKtBl
	EJ0W4xDkApWbJf1MJyYKe/nOjoXZz6qr5cSOEod0dduzlBvTKOPsAYfXAdFU9hMeQudRqTLC33wxx
	84LnrV4MF6ayCQ8F+eOrt+X2mCM4FKooMfRNP80Te0Bu1raOWt6QywUE6cAzeWR6lHb3GPw7YR92C
	6AWHoCkwYTsSb5adPUvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhKI-00000008lHS-285S;
	Mon, 21 Dec 2026 17:37:34 +0000
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhKD-00000008lF4-2yf0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:37:32 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1320118f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 09:37:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874648; x=1798479448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=EE7eNEQ3znw3Tev6NS9GPXUoYXHt4m7tDT+btJTP44FbN7dpKBkASvOkufmmtm22TU
         hfa0GkEbH6AO+DcPv55uqPAucFIRUmhomImwX8FBUdLIe0kFgW0h0c47CIvQU28A2o4O
         OK6gM9awv2XNTnwygT3Cz3twki1Ns3hvvLfMSNzY6EYusia2g6nQs8tR5hf9HEb9vWHf
         BiZDqjipt3wqZIwZyLnHx9zFMe47jvghAXC51KeFQs6MHU1Oh1txKtgRn90IwsVVW5Wa
         tqHoc/ntceebtRHoUiR2ZwfevIYa/YLOmNHuzd+Tqb+Yz1dXVXR6Na7PbpH3gkIXUgO8
         DYSg==
X-Forwarded-Encrypted: i=1; AL+hErG0ddVNo+e5bnIHqWKxgCnUB4uDpfyPERhC7RnmUMf7NkUKWHO63jP3CkmnI9eOGo+z7Limk8JTWmbL8DX/yvlh@lists.infradead.org
X-Gm-Message-State: AB4q+uGvE9OMfJoct9tTikV86+nidlS+18H681lYNvacQPhDlUCn4wPW
	WHvyCzX291ddg8A+XbRlnD4qR9VVM741q/v8hx7RzfiqJv/lNO4xo2kb
X-Gm-Gg: AZFdTZf+s209IQi3W1b+Ikv87psruZJm8y7LgtonogD0BCrsUjvXm+1f7tX/+JbLcqN
	6gfLDA9fmRmrZqqmvTdR14XHD7zjuq2IRrgsXtdWBFJg+5uambQ2pMIJ+xOSBu0J9dt8wIwqGQ+
	u8M23c2NK9MzOENSjpgEAG0cq5az30A/36cejGXA5eaA30ZrjvEMBVb9ckt7PxdfWkKyBGB2rja
	MztJWvLi++zhOUzrlKNTewk9pS1dhWxEOnsR5hqMlnJvdeInhXR3/v6dLtOsPopYAgKHWfu96ye
	+UrZmMSNOi4LZSxJAaP+1TDdyciusj43VcxPqo129X+4LjRm5DDYgsfziuYVkE/+efTvh3LrD4E
	5/fFQ+jP4vuJYFmqyZQpkj5XYuDyRLkWwYP6KjTcrtbMraKnWkVoPpLppEDXjsWrfLd3VcWsRfT
	pgt5S31chPvhdL2Ryb8msxG3gcvrBxmxX0JeBiTDsdSFSCpNNV5A7Ncf3gg/Ee9jVbQ0W4c/xyY
	KWOAkunoCVKpO9a+VAjuKEPMle0O0rFoOZZRtQF0FtdtzQT9rREi39d+zRhWmF1kaorjIBl2OJ2
	nGR23dD/yqkydso4fd3CI/R0DE5bG5OBVujK1oHdDUKbDYut4eh3VAgxsCBqJNkLKQB1P3M26Ww
	O96cpurgMdkSt0X5Z0uLgjvARBmIEkVQ6W66LDiEuIXZRu75sliRmXn8BXa7lWds8WQE=
X-Received: by 2002:adf:e00d:0:20b0:4ef:f30b:7d8a with SMTP id ffacd0b85a97d-4eff30b7fd9mr2671025f8f.44.1797874647519;
        Mon, 21 Dec 2026 09:37:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18915545f8f.8.2026.12.21.09.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:26 -0800 (PST)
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
Date: Mon, 21 Dec 2026 17:37:24 +0000
Message-ID: <20261221173724.340681-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_093729_753783_71A0CA79 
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


Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70BB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0gb80iCb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlVuKXyq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=; b=0gb80iCb5CD0xI78dgyVVdO6QX
	/eG3I5yZI1hwAxOlLnApGdYbaSs9aosxzV1XvEu/E/3KGsq52MeSIndcDozaA8vOFleIccqzxqz/9
	AgAQIvnyCjK/CuT3FY4/64ox/EdR5mbZK2OrfU+txoUkFWzqVW3OoRU6fTEa1JKcHjlnGtHmkuJRS
	16Li26NPagSFoRCWIxOp8ErDlNaEH5sLhbYryCYVDM6zo0amstQtk4DnAsfYEb2ZGdtQDOhXYAbul
	7tcL9I5Pzo1jBy9swiSFyzUKLF1sAp99iPUqnRvMbZkLcdSLPmz5iNxlkB953e518RK3Lwy/jhmNU
	JsZUOFpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpP-0000000DNdx-0gOR;
	Wed, 23 Dec 2026 12:52:23 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpC-0000000DNVa-36ax
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:52:13 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so100906a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030330; x=1798635130; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=;
        b=qlVuKXyqWtchnk9TFKX+upaosXzMSb2YvVCAsVONBg6udqbnJEIlhSH78w4lsHtgdX
         5YCLBHGL4LngdDmZaGxcXHd2FEJrTJCgUL3ebNO1/tWGZ9tOXUQYEnYkUbNQsF2uJiL7
         eRMiElmQ20DEiegV0KZO36uxwxowM1gFg0JX6CEPrhYwHO47/fG2wRClw4QFJQKUbH5W
         O5v9uB14nXJ/Kq+oFpEzeTwO1OiNyL0WmARy0JyBu1tIETAVvGyhRU0wxGeIGS/1oOjK
         Q1iWWMoyF8oHpecu7nl2kXPd/LvnsU6pSSqyxJGEXR3fd6xfB4Ag39e20xLjdT9suK63
         rS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030330; x=1798635130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGbtpo2lFfUfNPkKgHVhs38UDL+zLJMVHKam8yBkoug=;
        b=uHOneqDVJZQmIyq2Irw/dQCBpYnXcvYQdsKe5zyLei94jgrDx7uJnVXnpmMtTtFq8q
         ZZY6TL9fn4UfLQTst0z+92iyYvswxWv8GyThN9bB4uuMefTCA3Dl4NMefFgYcB5Sir2v
         N/aWiFKMl/dlIDEJ/er/ACqNTJeLfh4H/21M1SSn4Z/KmCFeKSSkRol06eLt03h4Rfr0
         I5Ibls2ESiGbaYT3C24piyx6gxhUkR4nXV+9pmro6x9peIbTzhlOqKUUX3oMArK+E3r/
         26Hkze3CV48d3GOH8IdpjcSfVfEarQ5MFxzweYXtDuceQV3XBQmd6cgTumfmK8MY566J
         Yq0Q==
X-Forwarded-Encrypted: i=1; AL+hErHgcp1ofz3o0dYHQCyPHw2A8OzFpyv9S9pFTJ+tFBNpi1e4VhLNWwFQa4wehYTRXzUydiNNreixFbbsXNhpXI6o@lists.infradead.org
X-Gm-Message-State: AB4q+uHMS8oBJ+ov7vlhRWGxbMehAvje9mjJeiKr5wdoC8Ay+sPW9S19
	tXK6YfFHP6bAsKzc/H4rzJnfx6mPesNO4XbOe2HInnBGd+VZ5Ck7TexQ
X-Gm-Gg: AZFdTZfkHDt0oF3PPE5kvtqHyx4uhXGyyi8Wsk6kkRidVxMJ30Mxmc8joANYC7r+ebF
	3jWgS/+tNklnWGmooLdpU+e/wgSbU+sMSQ+x5GhcdLiMP1Iluqq3OibpTkev00d0sd4xQBmvWkh
	yHR8BDnwZPYPBjLxOgnnD9Qz4TDWL2jd+o7/+eNQZ4OA2JJozYJ8PT1JuBo1Fb7Qo88bGIIO6IA
	VBcktMcF9xsKO4jOPJ6aBEBUpLqlejhL/AgiTQ5cK4A5EYoiaTROa00GnPtoXBTeXTekKcKvfb7
	0Cb1bnFFl680OJk9oartag8drYirJkADQ+JEs8rCQhkRXbu5Xgu3g8zKT2yBikZAybW8xaLDirV
	M04G01z9FZAN5ZhEqCBJar4z23juKOUtTWpRMD58wIDX67Cg6RyH8RWS44K4QgpS6wAIklvoOMu
	WYHwQsF61/5G2tzWNkxDDqaqm7tYinm7I5XaJFbT7kscpRqT84K/mPyQjiwz5OHwTfcd53OSCsV
	fQxLy32xsy2yh0zX64/R6imLgBZqxVgcU39Z9VFejx56eDUXVDJIZeC4OTqmTWuma0CEAC17fKF
	8MokVv+MjYK/eesPuN/j4mG0Mx7bpxGS1QDlafXllPu9jqQRjIov1ju6FhjZpvktgE+AmYPZKpt
	Q/ToLKTbLoFHHxWCyr1UnEcsa9d/IVPHXFfkxzXEINNtPnE/bqZROx4U18t8s9PKRQvT88Wky5s
	ns89nd6Uy/yJGhHADuJ/DoFEx9wQ==
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr4105885a91.13.1798030329788;
        Wed, 23 Dec 2026 04:52:09 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:09 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: rockchip: i2s-tdm: Manage hclk with runtime PM
Date: Wed, 23 Dec 2026 19:51:59 +0700
Message-Id: <20261223125201.4888-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_045210_811381_2F5A1348 
X-CRM114-Status: UNSURE (   6.48  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series fixes regcache handling on resume failure and improves
runtime PM handling during probe by replacing manual clock management
with runtime PM.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: rockchip: i2s-tdm: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: i2s-tdm: Let runtime PM manage clocks

 sound/soc/rockchip/rockchip_i2s_tdm.c | 72 ++++++++++++---------------
 1 file changed, 33 insertions(+), 39 deletions(-)

-- 
2.43.0


